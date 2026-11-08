import numpy as np
import matplotlib.pyplot as plt

from pytransform3d.batch_rotations import quaternion_slerp_batch
from pytransform3d.rotations import q_id, norm_matrix, quaternion_from_matrix
from pytransform3d.trajectories import plot_trajectory

# Define an SO(3)-element class
    
# Define an so(3)-element class
# class so3:

def hat(w):
    return np.array([[0, -w[2], w[1]],
                     [w[2], 0, -w[0]],
                     [-w[1], w[0], 0]])

n_steps = 10000
t_end = 10
delta = t_end / n_steps
P =  np.empty((n_steps, 7))
P[:, 0] = np.cos(np.linspace(-2 * np.pi, 2 * np.pi, n_steps))
P[:, 1] = np.sin(np.linspace(-2 * np.pi, 2 * np.pi, n_steps))
P[:, 2] = np.linspace(-1, 1, n_steps)

I = np.eye(3) * 5
R = np.empty((n_steps, 3, 3))
Omega = np.empty((n_steps, 3))
tau = np.full((n_steps, 3), np.array([1, 0, 0])) # torque

R_0 = np.array([[1, 0, 0], [0, 1, 0], [0, 0, 1]])
Omega_0 = np.array([0, 0, 0])

R[0, :, :] = R_0
P[0, 3:] = quaternion_from_matrix(R_0)
Omega[0, :] = Omega_0
I_inv = np.linalg.inv(I)

for i in range(1, n_steps):
    w = Omega[i - 1]
    dOmega = I_inv @ (tau[i - 1] - np.cross(w, I @ w))
    Omega[i] = Omega[i - 1] + delta * dOmega

    R[i] = R[i - 1] + delta * R[i - 1] @ hat(w)
    R[i] = norm_matrix(R[i])
    P[i, 3:] = quaternion_from_matrix(R[i])

ax = plot_trajectory(
    P=P, s=0.3, n_frames=100, normalize_quaternions=False, lw=2, c="k",
)
plt.show()


