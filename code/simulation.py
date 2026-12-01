import numpy as np
import matplotlib.pyplot as plt

from pytransform3d.rotations import norm_matrix
from pytransform3d.plot_utils import make_3d_axis, plot_sphere

import jax, jax.numpy as jnp
jax.config.update("jax_enable_x64", True)

# Simulation params
n_steps = 10000
t_end = jnp.pi * 16
Delta = t_end / n_steps

def hat(w):
    return np.array([[0, -w[2], w[1]],
                     [w[2], 0, -w[0]],
                     [-w[1], w[0], 0]])

theta_safe = jnp.pi / 3

def z_d(t):
    phi = 2 * jnp.pi * t / t_end
    theta = theta_safe + 0.2 * jnp.sin(t)
    return jnp.array([jnp.sin(theta) * jnp.cos(phi), 
                      jnp.sin(theta) * jnp.sin(phi), 
                      jnp.cos(theta)])

dz_d = jax.jacfwd(z_d)
ddz_d = jax.jacfwd(dz_d)

def omega_d(t):
    return jnp.cross(z_d(t), dz_d(t))

def domega_d(t):
    return jnp.cross(z_d(t), ddz_d(t))

# standard projection formula. Assumes |z| = 1.
def Proj(z, x):
    return x - np.dot(z, x) * z

# System params
J_1 = 4
J_2 = J_1
J_3 = 10
I = np.diag([J_1, J_2, J_3])
I_inv = np.linalg.inv(I)
rho = (J_1 - J_3) / J_1

# Control params
USE_FILTER = True
k_p = 4
k_d = 4

delta = 1 # This should really be delta to correspond with the text
epsilon = 0.1
gamma = 1

#Setup and initial conditions
R = np.empty((n_steps, 3, 3))
Omega = np.empty((n_steps, 3))
R[0] = np.eye(3)
Omega[0] = 0.0

ts = t_end * np.arange(n_steps) / n_steps
Zd_all  = np.asarray(jax.jit(jax.vmap(z_d))(ts))
Wd_all  = np.asarray(jax.jit(jax.vmap(omega_d))(ts))
dWd_all = np.asarray(jax.jit(jax.vmap(domega_d))(ts))

# feedback
def compute_torque(i, R, Om):
    w = np.transpose(R)[:, 2]
    z = R[:, 2]
    v = R @ np.array([Om[1], -Om[0], 0.0])
    lam = J_3 * Om[2] / J_1

    a_pd = Proj(z, Zd_all[i])
    e_v = v - np.cross(Wd_all[i], z)
    u_d = (k_p * a_pd - k_d * e_v
           + np.cross(dWd_all[i], z)
           + Proj(z, np.cross(Wd_all[i], v))
           - lam * np.cross(z, v))
    u_b = R.T @ u_d
    tau_d = np.array([-J_1 * u_b[1], J_1 * u_b[0]])
    if not USE_FILTER:
        return np.append(tau_d, 0)
    mu = delta / J_1
    e_1 = Om[0] + mu * w[1]
    e_2 = Om[1] - mu * w[0]
    h = w[2] - np.cos(theta_safe) - epsilon * J_1 * 0.5 * (e_1 ** 2 + e_2 ** 2)
    a_1 = rho * Om[1] * Om[2] + mu * (w[2] * Om[0] - w[0] * Om[2])
    a_2 = -rho * Om[0] * Om[2] + mu * (w[2] * Om[1] - w[1] * Om[2])
    beta = (w[0] * Om[1] - w[1] * Om[0]) - epsilon * J_1 * (e_1 * a_1 + e_2 * a_2)
    n = -epsilon * np.array([e_1, e_2])
    a_f = beta + np.dot(n, tau_d) + gamma * h
    b = np.dot(n, n)
    if b <= 1e-12 or a_f >= 0:
        return np.append(tau_d, 0)
    else:
        tau = tau_d - a_f / b * n
        return np.append(tau, 0)

# simulation loop
for i in range(n_steps - 1):
    Ri, Om = R[i], Omega[i]
    tau = compute_torque(i, Ri, Om)
    Omega[i + 1] = Om + Delta * (I_inv @ (tau - np.cross(Om, I @ Om)))
    R[i + 1] = norm_matrix(Ri + Delta * Ri @ hat(Om))

# claude-generated plotting tool
def plot_s2(Z, Zd=None, theta_safe=None, elev=25, azim=-60):
    ax = make_3d_axis(1.0, 111, unit=None)  # unit-cube axes
    plot_sphere(ax=ax, radius=1.0, alpha=0.25, color="gray", wireframe=False)

    # safe-set boundary: circle at polar angle theta_safe
    if theta_safe is not None:
        phi = np.linspace(0, 2 * np.pi, 200)
        s, c = np.sin(theta_safe), np.cos(theta_safe)
        ax.plot(s * np.cos(phi), s * np.sin(phi), c * np.ones_like(phi), "k", lw=1.5)

    # desired trajectory (dotted blue)
    if Zd is not None:
        ax.plot(*Zd.T, "b:", lw=1.5)

    # actual trajectory (red), start marker
    ax.plot(*Z.T, "r", lw=1.5)
    ax.scatter(*Z[0], color="g", s=20)

    ax.view_init(elev=elev, azim=azim)
    ax.set_xlabel("$x$"); ax.set_ylabel("$y$"); ax.set_zlabel("$z$")
    ax.set_box_aspect((1, 1, 1))
    return ax

Z = R[:, :, 2]
ts = t_end * np.arange(n_steps) / n_steps
Zd = np.asarray(jax.vmap(z_d)(ts))

plot_s2(Z, Zd, theta_safe)
plt.show()


