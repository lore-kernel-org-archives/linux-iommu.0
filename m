Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677217;
	b=mrZiFDqJVqTMqSvO5RExfmaqlkkutXyHRkYKlKBGizim8OQwzgHRkk/cDQJfI/v+CIY1
	 dJUVf4mobR7eChU9Q5CCa/VSp7K7jSIiSc61NwydvOIcjCcM26hCLm/X0Xr/Bht5mK3nR
	 mAZVm9NTXG4u8zftgBTm8c/yWm71CKLMa5tnS4If2CEvTansqergInb3QvlBX2z37/UWC
	 1MQmkw4VjeYFwfzQGTdV390wGB3vYNJ/WIbcLQiYti2fmQTG1ZvKRt+zqO5oBV06rpPM9
	 AJh7n1AQmRFt0yeIU6ans3PYI1F72L+N02Wm/CJfGdBWt7A9a8N2zkBy53IHUPhAf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVtaW7aPpqqUZAFXvC2/oR/+neLmxoTt6FkTvGMMuHA=;
	b=MoFq7XJIgrjdbxZj7EYZ9xIYb7TZsBpZItdswf97DUJvZH2kEwZTVaijkMJw0U9zfgoo
	 iVCj54IVEPn3TLboK2zhMjdwOGamH0/6EeRiXBkitHI7XW7xl6h9CZNF9vXqCnkDhW8r/
	 lBYIkmAvum417SH16yCP8PTC8zr1SuKHr4xlIyt3j34PcTWgwUobbbxZtn6Abl3Z4VneO
	 VNp6uk6AvlwDSBnn1z2tBDk/jPNu15nsAM/EV903MVYsllBZ6EyeCOdcj9b3JyO9EDdhs
	 RPSL/M57iTJceAPPxPhAE6XhWfNZfzGW4e3OxNJapZf3SWUbfGfJsXuhi+qd+A74UbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTxGw1Aw;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE62606A687
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE62606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTxGw1Aw
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04fab527eso34163075ad.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677216; x=1797282016; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVtaW7aPpqqUZAFXvC2/oR/+neLmxoTt6FkTvGMMuHA=;
        b=gTxGw1AwZ7vUQDYB+kl8udUpJXmwGIKIwLLVkp2Klv3L4gn25zTlIoye4Zp126Kte0
         G89ii3z+1ICweMcnyd9YagVy4GdTkbTxuVW20f0sZueRF/dLHOvoxiS9M+hKhGkZ2xrH
         JZqL3ftT5I1XPcp6A8Ag8bqXT3LTisJS//JBtdM00XKQwZSpnlAPa2OWB84tCnJmqWdf
         6mIvI6oIongi+lBynnifBXEUORBjczUSUl5DoiRgnjltg3kp282HKiy1JU50yE7xfjld
         TJ9FGMrFp9PSI3nZr9hl+NM752KUf83u6s+qqNA/XHipIRx5khADDca9Grt1cm+iMFEg
         oUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677216; x=1797282016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVtaW7aPpqqUZAFXvC2/oR/+neLmxoTt6FkTvGMMuHA=;
        b=Us3VYGarOk3D2A4xNIXPZWyOAL+ql+Jdrv4sUE4Au3Cyt8GeGqzTNT/Ed/f6LiPtFY
         W6kJbAd2o/H0y/toRo+qSXtvdBMEMej57qUXxEertlkCwxkalRQfMP50GQmEaSkbTHrG
         k6PS3GVt76stGlYaD2P6Lgbe4KrlHdgD1MPAIC2+sApZEpExwcSDstgsN2RDQjbD4d6E
         X8KiB60cE64xCbcYbECly/eHSUan9kArQz3PB3iqct6oaJARVxZqijAt2XsbcD0cUSVq
         IDAcErjDcIgjm8FlX48/PMPn/AkOxDM4AinQDXIhRpwQ6U+txVQHHLEGG9hNGJo8F8Mo
         dqCg==
X-Forwarded-Encrypted: i=1; AL+hErEu/EksbnkYqNkwNx/lN8bfcqXtQlSNwn6QIkGt/LQ1q38aCgK8IyKQm3j4J+INsf/UxeF7Iw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHrEI8pdg/6lmIf1zsScvILJGIvBAhBKh5rR+IIpfWblp/CM0GQ
	2UrJPpCbbIag/G9glVdn2oQllKzYyyFOtTy/vDRCyVqOY3GLq1/lVLzJ
X-Gm-Gg: AZFdTZftIBzKUbov3Xv+KKuB6lxp7YkzE/ELKBszNHZIGCHzXbZfJoE1L5wlIh+AJVW
	CxXsHxM4LmlDxeLY/J9/NWF7oJ66GzCB+Qt/WMqFB+c3eqPGMkGDY5EuwsIglKWX9kDok/OvEbx
	QgjrUNI/Bd7kQB8bkOw0QopdPQALA4zqsQLmb5GPc3GEKFOSVQ5CJbwv4RUYi0Xi39XF239sDSp
	2Zy0cCew3ZDJb89cI8bbK/pesaP8B6yOdiYGT/2LsghmubDE+xQ2EQTtr09Z+vcCCwnYgsW7Yp/
	kx1oJILHyR0urMt4fTU/HaZ6+jpkwWh1dfptmG6JoY5KrkBRrjG+67ncjr9Ho8aTKiV10fyhBDb
	qAdnGEdXPIELu4PwzgMuJuxVFNVKVXAEu2kuyWbH1FCU9aOgiH2O2v4HXrt/jYDbxkA84c0wJ8G
	rwJZn6qYbl8SLpEN5cckjVRbDcu+DMDmlwmz45cFf4PaRs6bPENwafdwJOcE2sEtnU7yXmR7zZV
	z3OVQUI5f74S2X/CPcBUuqVbYwTKr/kWVtsIpU3VaWM43XwlL2ZScgrTp4Fm/0uZiB1g3VX+EUT
	Kq3jKcYLG4TyJXYwgtzYjowYidHZYxJaSSZvbE8R19tnmWAZASmiVok9dBvTdV2503rgzUpZi8J
	7E+Ql47794Q+gEpsZFkA03RofM033AalB3TqJRxAXo5swK30YR/YVY25MXelI9IKwrhk/6I5WjQ
	==
X-Received: by 2002:a17:902:da90:b0:2ed:a8bc:6d9e with SMTP id d9443c01a7336-2f1ba166e1bmr110889505ad.30.1796677215477;
        Mon, 07 Dec 2026 13:00:15 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e84esm55884165ad.2.2026.12.07.13.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:00:15 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org,
	kuba@kernel.org,
	bhelgaas@google.com,
	robin.murphy@arm.com,
	saeedm@nvidia.com,
	leonro@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: [PATCH bpf-next 10/12] net: bpf_nic: mlx5: Bring up the firmware
Date: Mon,  7 Dec 2026 20:58:56 +0000
Message-ID: <20261207205900.4033348-11-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

igb shows that a driver in BPF works. mlx5 shows that it works for a fast
card with complex firmware. This is the first of three patches: it talks
to the firmware.

The firmware runs commands that the driver puts into a queue in memory. It
keeps its own state in pages of the host, and can ask for more pages while
a command runs:

  driver                              firmware
  ------                              --------
  post a command          ------->    run it
  wait                    <-------    event: give me pages
  post MANAGE_PAGES       ------->    use the pages
  wait                    <-------    the command is complete

The layouts of the commands come from mlx5_ifc.h.

The driver remembers the objects that its commands create, and destroys
them in reverse order.

If the firmware fails, service() returns an error, and the kernel resets
the function. Another function can ask for a reset of the whole card. The
driver waits for that reset. It never asks for one itself.

The driver cannot attach yet. The next two patches add the other ops.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 drivers/net/bpf_nic/progs/driver.h   |    1 +
 drivers/net/bpf_nic/progs/mlx5.bpf.c | 1018 ++++++++++++++++++++++++++
 drivers/net/bpf_nic/progs/mlx5.h     |  264 +++++++
 3 files changed, 1283 insertions(+)
 create mode 100644 drivers/net/bpf_nic/progs/mlx5.bpf.c
 create mode 100644 drivers/net/bpf_nic/progs/mlx5.h

diff --git a/drivers/net/bpf_nic/progs/driver.h b/drivers/net/bpf_nic/progs/driver.h
index bebb7b7770ce..04cc6cf2fa7f 100644
--- a/drivers/net/bpf_nic/progs/driver.h
+++ b/drivers/net/bpf_nic/progs/driver.h
@@ -29,6 +29,7 @@ typedef __s32 s32;
 #define __arena		__attribute__((address_space(1), btf_type_tag("arena")))
 #define __cacheline	__attribute__((aligned(64)))
 
+#define ARRAY_SIZE(a)		(sizeof(a) / sizeof((a)[0]))
 #define BIT(n)			(1UL << (n))
 #define DIV_ROUND_UP(x, d)	(((x) + (d) - 1) / (d))
 #define ALIGN(x, a)		(DIV_ROUND_UP(x, a) * (a))
diff --git a/drivers/net/bpf_nic/progs/mlx5.bpf.c b/drivers/net/bpf_nic/progs/mlx5.bpf.c
new file mode 100644
index 000000000000..c1d02b29f31f
--- /dev/null
+++ b/drivers/net/bpf_nic/progs/mlx5.bpf.c
@@ -0,0 +1,1018 @@
+// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
+/*
+ * BPF driver for Ethernet on ConnectX-6 Dx, 7 and 8 and on BlueField-3, as a PF
+ * or a VF:
+ *
+ *   control path:  ops that sleep ---> commands ---> firmware of the card
+ *   data path:     xmit(), poll() <--> rings in the arena <--> card
+ *
+ * Derived from drivers/net/ethernet/mellanox/mlx5/core,
+ * Copyright (c) 2013-2021, Mellanox Technologies. All rights reserved.
+ * Copyright (c) 2021, NVIDIA CORPORATION & AFFILIATES.
+ */
+#include "mlx5.h"
+
+static struct mlx5_dev __arena *mdev;
+
+static u32 mlx5_read(struct bpf_nic *nic, u32 reg)
+{
+	return be32_to_cpu(bpf_nic_read32(nic, reg));
+}
+
+static void mlx5_write(struct bpf_nic *nic, u32 reg, u32 val)
+{
+	bpf_nic_write32(nic, reg, cpu_to_be32(val));
+}
+
+static u32 mlx5_uar(u32 reg)
+{
+	return mdev->uar.id * MLX5_ADAPTER_PAGE_SIZE + reg;
+}
+
+/* Health */
+
+static u32 mlx5_get_nic_state(struct bpf_nic *nic)
+{
+	u32 val = mlx5_read(nic, MLX5_ISEG_CMDQ_ADDR_L_SZ);
+
+	return FIELD_GET(MLX5_NIC_IFC, val);
+}
+
+static bool mlx5_wants_reset(struct bpf_nic *nic)
+{
+	return (mlx5_read(nic, MLX5_ISEG_HEALTH_RFR) & MLX5_RFR) &&
+	       (mlx5_read(nic, MLX5_ISEG_HEALTH_SYND) & MLX5_SYND);
+}
+
+static bool mlx5_has_fatal_error(struct bpf_nic *nic)
+{
+	u32 state = mlx5_get_nic_state(nic);
+
+	if (mlx5_read(nic, MLX5_ISEG_HEALTH_FW_VER) == ~0U)
+		return true;
+	if (state == MLX5_INITIAL_SEG_NIC_INTERFACE_DISABLED && mdev->enabled)
+		return true;
+	if (state == MLX5_INITIAL_SEG_NIC_INTERFACE_SW_RESET)
+		return true;
+	return mlx5_wants_reset(nic);
+}
+
+/*
+ * The firmware changes a counter while it is alive. Returns the milliseconds
+ * since the driver saw it change.
+ */
+static u64 mlx5_poll_heartbeat(struct bpf_nic *nic)
+{
+	u32 count = mlx5_read(nic, MLX5_ISEG_HEALTH_COUNTER);
+	u64 now = bpf_ktime_get_ns();
+
+	if (count != mdev->health_counter || !mdev->last_heartbeat)
+		mdev->last_heartbeat = now;
+	mdev->health_counter = count;
+	return (now - mdev->last_heartbeat) / NSEC_PER_MSEC;
+}
+
+/*
+ * Commands. The driver posts an entry of the command queue, and the firmware
+ * clears the owner bit when it is done:
+ *
+ *   struct mlx5_cmd_layout
+ *   +--------------------+
+ *   | in_ptr  -----------|--> 512 bytes of input --> 512 bytes --> ...
+ *   | 16 bytes of input  |
+ *   | 16 bytes of output |
+ *   | out_ptr -----------|--> 512 bytes of output --> 512 bytes --> ...
+ *   | owner bit          |
+ *   +--------------------+    mailbox: a list of struct mlx5_cmd_prot_block
+ *
+ * One op that can sleep runs at a time, so commands need no lock.
+ */
+
+static u32 mlx5_calc_cmd_blocks(u32 len)
+{
+	len -= MLX5_CMD_INLINE_SIZE;
+	return DIV_ROUND_UP(len, MLX5_CMD_DATA_BLOCK_SIZE);
+}
+
+/* Returns the address of an empty mailbox for a message of @len bytes */
+static u64 mlx5_cmd_mailbox(struct mlx5_cmd_prot_block __arena *blocks, u32 len)
+{
+	u32 nr = mlx5_calc_cmd_blocks(len);
+
+	arena_memset(blocks, 0, nr * sizeof(*blocks));
+	for (u32 i = 0; i < nr; i++) {
+		u64 next = i + 1 < nr ? dma_addr(&blocks[i + 1]) : 0;
+
+		blocks[i].next = cpu_to_be64(next);
+		blocks[i].block_num = cpu_to_be32(i);
+		blocks[i].token = mdev->token;
+	}
+	return nr ? dma_addr(blocks) : 0;
+}
+
+static u8 mlx5_xor8(const void __arena *buf, u32 len)
+{
+	const u8 __arena *bytes = buf;
+	u8 sum = 0;
+
+	for (u32 i = 0; i < len; i++)
+		sum ^= bytes[i];
+	return sum;
+}
+
+__weak __noinline void mlx5_cmd_post(struct bpf_nic *nic __arg_trusted,
+				     struct mlx5_cmd __arena *cmd, u32 outlen)
+{
+	struct mlx5_cmd_layout __arena *lay = cmd->lay;
+	u32 left = cmd->inlen - MLX5_CMD_INLINE_SIZE;
+
+	mdev->token = mdev->token % 255 + 1;	/* never 0 */
+
+	arena_memset(lay, 0, sizeof(*lay));
+	lay->type = MLX5_CMD_QUEUE_ENTRY_TYPE_PCIE_CMD_IF_TRANSPORT;
+	lay->inlen = cpu_to_be32(cmd->inlen);
+	lay->in_ptr = cpu_to_be64(mlx5_cmd_mailbox(cmd->in_blocks, cmd->inlen));
+	lay->outlen = cpu_to_be32(outlen);
+	lay->out_ptr = cpu_to_be64(mlx5_cmd_mailbox(cmd->out_blocks, outlen));
+	lay->token = mdev->token;
+
+	arena_memcpy(lay->in, cmd->in.first, MLX5_CMD_INLINE_SIZE);
+	for (u32 i = 0; left; i++) {
+		u32 len = min(left, MLX5_CMD_DATA_BLOCK_SIZE);
+
+		arena_memcpy(cmd->in_blocks[i].data, cmd->in.rest[i], len);
+		left -= len;
+	}
+
+	lay->status_own = CMD_OWNER_HW;
+	lay->sig = ~mlx5_xor8(lay, sizeof(*lay));
+	mlx5_write(nic, MLX5_ISEG_CMD_DBELL, BIT(cmd->index));
+}
+
+__weak __noinline int mlx5_cmd_reply(struct mlx5_cmd __arena *cmd, u32 outlen)
+{
+	u32 nr = mlx5_calc_cmd_blocks(outlen);
+	u8 delivery, status;
+
+	bpf_nic_dma_rmb();	/* read the output after the owner */
+	arena_memcpy(cmd->out.first, cmd->lay->out, MLX5_CMD_INLINE_SIZE);
+	for (u32 i = 0; i < nr; i++)
+		arena_memcpy(cmd->out.rest[i], cmd->out_blocks[i].data,
+			     MLX5_CMD_DATA_BLOCK_SIZE);
+
+	delivery = cmd->lay->status_own >> 1;
+	status = MLX5_GET(cmd_out, &cmd->out, status);
+	if (!delivery && !status)
+		return 0;
+
+	if (mdev->cmd_failures++ < MLX5_CMD_MAX_WARNINGS)
+		bpf_printk("mlx5: opcode %x delivery %x status %x syndrome %x",
+			   MLX5_GET(cmd_in, &cmd->in, opcode), delivery, status,
+			   MLX5_GET(cmd_out, &cmd->out, syndrome));
+	return -EIO;
+}
+
+static void mlx5_poll_events(struct bpf_nic *nic);
+
+/*
+ * The firmware can need pages to complete a command. It asks for them with an
+ * event:
+ *
+ *   mlx5_cmd_run(cmd, poll_events = true)
+ *     mlx5_poll_events()
+ *       mlx5_cmd_run(pages_cmd, poll_events = false)
+ *
+ * This is inlined, or the verifier would see a recursion.
+ */
+static __always_inline int mlx5_cmd_run(struct bpf_nic *nic,
+					struct mlx5_cmd __arena *cmd,
+					u32 outlen, bool poll_events)
+{
+	u32 step = 10;
+
+	if (mdev->lost)
+		return -ETIME;
+
+	mlx5_cmd_post(nic, cmd, outlen);
+	for (u32 us = 0; us < MLX5_CMD_MS * USEC_PER_MSEC; us += step) {
+		step = min(2 * step, MLX5_CMD_POLL_US);
+		if (bpf_nic_sleep(nic, step))
+			break;
+		if (!(READ_ONCE(cmd->lay->status_own) & CMD_OWNER_HW))
+			return mlx5_cmd_reply(cmd, outlen);
+
+		if (poll_events)
+			mlx5_poll_events(nic);
+		if (mdev->lost)
+			break;
+		if (step < MLX5_CMD_POLL_US)
+			continue;
+
+		/* The command is slow. Do not wait for dead firmware. */
+		if (mlx5_has_fatal_error(nic))
+			break;
+		if ((us / step + 1) % MLX5_POLLS_PER_HEARTBEAT == 0 &&
+		    mlx5_poll_heartbeat(nic) >= MLX5_HEARTBEAT_MS)
+			break;
+	}
+
+	/* The card still owns the entry. Only a reset gets it back. */
+	mdev->lost = true;
+	return -ETIME;
+}
+
+/* Add zeroed bytes to the input of the command, for the caller to fill in */
+static void __arena *mlx5_cmd_put(u32 len)
+{
+	void __arena *tail = (void __arena *)&mdev->cmd.in + mdev->cmd.inlen;
+
+	arena_memset(tail, 0, len);
+	mdev->cmd.inlen += len;
+	return tail;
+}
+
+/* Start a new command. Returns its input. */
+static void __arena *mlx5_cmd_init(u16 opcode, u32 len)
+{
+	void __arena *in;
+
+	mdev->cmd.inlen = 0;
+	in = mlx5_cmd_put(len);
+	MLX5_SET(cmd_in, in, opcode, opcode);
+	return in;
+}
+
+/* Run the command. The next one overwrites its output in mdev->cmd.out. */
+__weak __noinline int mlx5_cmd_query(struct bpf_nic *nic __arg_trusted,
+				     u32 outlen)
+{
+	return mlx5_cmd_run(nic, &mdev->cmd, outlen, true);
+}
+
+/* Run a command whose output needs no mailbox */
+static int mlx5_cmd_exec(struct bpf_nic *nic)
+{
+	return mlx5_cmd_query(nic, MLX5_CMD_INLINE_SIZE);
+}
+
+/* Start an ACCESS_REG command. Returns the register, to be filled in. */
+static void __arena *mlx5_reg_init(u16 id, u32 size, bool write)
+{
+	void __arena *in;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_ACCESS_REG,
+			   MLX5_ST_SZ_BYTES(access_register_in));
+	MLX5_SET(access_register_in, in, op_mod, !write);
+	MLX5_SET(access_register_in, in, register_id, id);
+	return mlx5_cmd_put(size);
+}
+
+static int mlx5_reg_exec(struct bpf_nic *nic)
+{
+	return mlx5_cmd_query(nic, mdev->cmd.inlen);
+}
+
+/*
+ * Objects that the firmware creates, such as rings and tables. A new object can
+ * use older ones. So they are on a stack, and the newest is destroyed first.
+ */
+
+/* Run a command that creates @obj */
+__weak __noinline int mlx5_create_obj(struct bpf_nic *nic __arg_trusted,
+				      struct mlx5_obj __arena *obj,
+				      u16 destroy_opcode)
+{
+	int err;
+
+	err = mlx5_cmd_exec(nic);
+	if (err)
+		return err;
+
+	/* The ID is in the same place for all kinds of objects */
+	obj->id = MLX5_GET(alloc_pd_out, &mdev->cmd.out, pd);
+	obj->destroy_opcode = destroy_opcode;
+	obj->exists = true;
+	obj->prev = mdev->last_obj;
+	mdev->last_obj = obj;
+	return 0;
+}
+
+/* Create an object that has no parameters */
+static int mlx5_alloc_obj(struct bpf_nic *nic, struct mlx5_obj __arena *obj,
+			  u16 opcode, u16 destroy_opcode)
+{
+	mlx5_cmd_init(opcode, MLX5_CMD_INLINE_SIZE);
+	return mlx5_create_obj(nic, obj, destroy_opcode);
+}
+
+static int mlx5_destroy_obj(struct bpf_nic *nic, struct mlx5_obj __arena *obj)
+{
+	u16 op = obj->destroy_opcode;
+	void __arena *in;
+
+	/* Commands poll EQs. This one must not poll the EQ that it destroys. */
+	obj->exists = false;
+
+	in = mlx5_cmd_init(op, MLX5_ST_SZ_BYTES(dealloc_pd_in));
+	MLX5_SET(dealloc_pd_in, in, pd, obj->id);
+	return mlx5_cmd_exec(nic);
+}
+
+/* Destroy all objects that were created after @keep */
+static int mlx5_destroy_objs(struct bpf_nic *nic, struct mlx5_obj __arena *keep)
+{
+	int err;
+
+	while (mdev->last_obj != keep) {
+		struct mlx5_obj __arena *obj = mdev->last_obj;
+
+		mdev->last_obj = obj->prev;
+		err = mlx5_destroy_obj(nic, obj);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
+/*
+ * Pages. The firmware keeps its state in memory of the host:
+ *
+ *   arena --reserve--> free_pages[] --give--> firmware
+ *                           ^                    |
+ *                           +------reclaim-------+
+ */
+
+__weak __noinline int mlx5_manage_pages(struct bpf_nic *nic __arg_trusted,
+					u16 op_mod, u32 function, u32 npages)
+{
+	struct mlx5_cmd __arena *cmd = &mdev->pages_cmd;
+	u32 outlen = MLX5_ST_SZ_BYTES(manage_pages_out);
+
+	cmd->inlen = MLX5_ST_SZ_BYTES(manage_pages_in);
+	if (op_mod == MLX5_PAGES_TAKE)
+		outlen += npages * sizeof(__be64);
+	else
+		cmd->inlen += npages * sizeof(__be64);
+
+	MLX5_SET(manage_pages_in, &cmd->in, opcode, MLX5_CMD_OP_MANAGE_PAGES);
+	MLX5_SET(manage_pages_in, &cmd->in, op_mod, op_mod);
+	MLX5_SET(manage_pages_in, &cmd->in, function_id, function);
+	MLX5_SET(manage_pages_in, &cmd->in, embedded_cpu_function,
+		 !!(function & EC_FUNCTION_MASK));
+	MLX5_SET(manage_pages_in, &cmd->in, input_num_entries, npages);
+	return mlx5_cmd_run(nic, cmd, outlen, false);
+}
+
+/* Make sure that free_pages[] has at least @npages */
+static int mlx5_reserve_pages(struct bpf_nic *nic, u32 npages)
+{
+	u8 __arena *mem;
+
+	if (npages > MLX5_MAX_FW_PAGES - mdev->fw_pages)
+		return -ENOMEM;
+
+	while (mdev->num_free_pages < npages) {
+		mem = dma_alloc(nic, MLX5_FW_CHUNK);
+		if (!mem)
+			return -ENOMEM;
+		for (u32 i = 0; i < MLX5_FW_CHUNK; i += MLX5_ADAPTER_PAGE_SIZE)
+			mdev->free_pages[mdev->num_free_pages++] =
+				cpu_to_be64(dma_addr(mem + i));
+	}
+	return 0;
+}
+
+static void mlx5_pop_pages(void __arena *pas, u32 npages)
+{
+	mdev->num_free_pages -= npages;
+	mdev->fw_pages += npages;
+	arena_memcpy(pas, &mdev->free_pages[mdev->num_free_pages],
+		     npages * sizeof(__be64));
+}
+
+static void mlx5_push_pages(void __arena *pas, u32 npages)
+{
+	arena_memcpy(&mdev->free_pages[mdev->num_free_pages], pas,
+		     npages * sizeof(__be64));
+	mdev->num_free_pages += npages;
+	mdev->fw_pages -= npages;
+}
+
+__weak __noinline int mlx5_give_pages(struct bpf_nic *nic __arg_trusted,
+				      u32 function, u32 npages)
+{
+	void __arena *in = &mdev->pages_cmd.in;
+	void __arena *pas = MLX5_ADDR_OF(manage_pages_in, in, pas);
+	int err;
+
+	err = mlx5_reserve_pages(nic, npages);
+	if (err) {
+		/* If the request is an event, the firmware needs a reply */
+		if (mdev->pages_eq.obj.exists)
+			mlx5_manage_pages(nic, MLX5_PAGES_CANT_GIVE, function,
+					  0);
+		return err;
+	}
+
+	while (npages) {
+		u32 n = min(npages, MLX5_CMD_MAX_PAGES);
+
+		mlx5_pop_pages(pas, n);
+		if (mlx5_manage_pages(nic, MLX5_PAGES_GIVE, function, n)) {
+			mlx5_push_pages(pas, n);
+			return -EIO;
+		}
+		npages -= n;
+	}
+	return 0;
+}
+
+/* The firmware can return fewer pages than @npages */
+static int mlx5_reclaim_pages(struct bpf_nic *nic, u32 function, u32 npages)
+{
+	void __arena *out = &mdev->pages_cmd.out;
+	void __arena *pas = MLX5_ADDR_OF(manage_pages_out, out, pas);
+	u32 n, claimed;
+	int err;
+
+	while (npages) {
+		n = min(npages, MLX5_CMD_MAX_PAGES);
+		err = mlx5_manage_pages(nic, MLX5_PAGES_TAKE, function, n);
+		if (err)
+			return err;
+
+		claimed = MLX5_GET(manage_pages_out, out, output_num_entries);
+		mlx5_push_pages(pas, min(claimed, n));
+		if (claimed < n)
+			break;
+		npages -= n;
+	}
+	return 0;
+}
+
+static int mlx5_satisfy_startup_pages(struct bpf_nic *nic, bool boot)
+{
+	void __arena *in, *out = &mdev->cmd.out;
+	s32 npages;
+	int err;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_QUERY_PAGES,
+			   MLX5_ST_SZ_BYTES(query_pages_in));
+	MLX5_SET(query_pages_in, in, op_mod,
+		 boot ? MLX5_QUERY_PAGES_IN_OP_MOD_BOOT_PAGES :
+			MLX5_QUERY_PAGES_IN_OP_MOD_INIT_PAGES);
+	err = mlx5_cmd_exec(nic);
+	if (err)
+		return err;
+
+	mdev->func_id = MLX5_GET(query_pages_out, out, function_id);
+	npages = MLX5_GET(query_pages_out, out, num_pages);
+	return npages > 0 ? mlx5_give_pages(nic, mdev->func_id, npages) : 0;
+}
+
+/* The reset after remove() takes the pages that do not come back in time */
+static int mlx5_reclaim_all_pages(struct bpf_nic *nic)
+{
+	int err;
+
+	for (u32 ms = 0; ms < MLX5_RECLAIM_MS && mdev->fw_pages; ms++) {
+		err = mlx5_reclaim_pages(nic, mdev->func_id, mdev->fw_pages);
+		if (err)
+			return err;
+		err = bpf_nic_sleep(nic, USEC_PER_MSEC);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
+/* Events. The card writes them into an event queue (EQ). */
+
+/* Take the next event, if there is one */
+static struct mlx5_eqe __arena *mlx5_eq_next(struct mlx5_eq __arena *eq)
+{
+	u32 ci = eq->cons_index;
+	struct mlx5_eqe __arena *eqe = &eq->eqes[ci % MLX5_EQ_SIZE];
+
+	/* The owner bit flips with each round */
+	if ((READ_ONCE(eqe->owner) ^ (ci >> MLX5_LOG_EQ_SIZE)) & 1)
+		return NULL;
+	bpf_nic_dma_rmb();	/* read the event after the owner */
+	eq->cons_index++;
+	return eqe;
+}
+
+static __always_inline void
+mlx5_eq_update_ci(struct bpf_nic *nic, struct mlx5_eq __arena *eq, bool arm)
+{
+	u32 reg = mlx5_uar(arm ? MLX5_EQ_DOORBELL_ARM : MLX5_EQ_DOORBELL);
+	u32 ci = eq->cons_index & MLX5_CI_MASK;
+
+	mlx5_write(nic, reg, eq->obj.id << MLX5_EQN_SHIFT | ci);
+}
+
+static void mlx5_handle_event(struct bpf_nic *nic, struct mlx5_eqe __arena *eqe)
+{
+	u32 function;
+	s32 npages;
+
+	switch (eqe->type) {
+	case MLX5_EVENT_TYPE_PAGE_REQUEST:
+		function = be32_to_cpu(eqe->function);
+		npages = be32_to_cpu(eqe->num_pages);
+
+		/* Ignore errors, since the firmware can drop its request */
+		if (npages < 0)
+			mlx5_reclaim_pages(nic, function, -(u32)npages);
+		else
+			mlx5_give_pages(nic, function, npages);
+		break;
+	}
+}
+
+__weak __noinline void mlx5_poll_eq(struct bpf_nic *nic __arg_trusted,
+				    struct mlx5_eq __arena *eq, bool arm)
+{
+	struct mlx5_eqe __arena *eqe;
+	u32 i;
+
+	if (!eq->obj.exists)
+		return;
+
+	for (i = 0; i < MLX5_EQ_POLLING_BUDGET; i++) {
+		eqe = mlx5_eq_next(eq);
+		if (!eqe)
+			break;
+		mlx5_handle_event(nic, eqe);
+	}
+	if (i || arm)
+		mlx5_eq_update_ci(nic, eq, arm);
+}
+
+static void mlx5_poll_events(struct bpf_nic *nic)
+{
+	mlx5_poll_eq(nic, &mdev->pages_eq, false);
+}
+
+/* A command that creates a ring ends with the list of its pages */
+static void mlx5_cmd_put_pas(void __arena *ring, u32 size)
+{
+	u32 nr = DIV_ROUND_UP(size, MLX5_ADAPTER_PAGE_SIZE);
+	__be64 __arena *pas = mlx5_cmd_put(nr * sizeof(*pas));
+	u64 addr = dma_addr(ring);
+
+	for (u32 i = 0; i < nr; i++)
+		pas[i] = cpu_to_be64(addr + i * MLX5_ADAPTER_PAGE_SIZE);
+}
+
+static int mlx5_alloc_eq(struct bpf_nic *nic, struct mlx5_eq __arena *eq)
+{
+	eq->eqes = dma_alloc(nic, MLX5_EQ_SIZE * sizeof(*eq->eqes));
+	return eq->eqes ? 0 : -ENOMEM;
+}
+
+static int mlx5_create_eq(struct bpf_nic *nic, struct mlx5_eq __arena *eq,
+			  u32 vector, u64 events)
+{
+	void __arena *in, *eqc;
+
+	eq->cons_index = 0;
+	for (u32 i = 0; i < MLX5_EQ_SIZE; i++)
+		eq->eqes[i].owner = MLX5_EQE_OWNER_INIT_VAL;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_EQ,
+			   MLX5_ST_SZ_BYTES(create_eq_in));
+	MLX5_ARRAY_SET64(create_eq_in, in, event_bitmask, 0, events);
+	eqc = MLX5_ADDR_OF(create_eq_in, in, eq_context_entry);
+	MLX5_SET(eqc, eqc, log_eq_size, MLX5_LOG_EQ_SIZE);
+	MLX5_SET(eqc, eqc, uar_page, mdev->uar.id);
+	MLX5_SET(eqc, eqc, intr, vector);
+	mlx5_cmd_put_pas(eq->eqes, MLX5_EQ_SIZE * sizeof(*eq->eqes));
+	return mlx5_create_obj(nic, &eq->obj, MLX5_CMD_OP_DESTROY_EQ);
+}
+
+static int mlx5_start_events(struct bpf_nic *nic)
+{
+	int err;
+
+	err = mlx5_alloc_eq(nic, &mdev->pages_eq);
+	if (err)
+		return err;
+
+	/* A UAR is a page of doorbells. One is enough for all rings. */
+	err = mlx5_alloc_obj(nic, &mdev->uar, MLX5_CMD_OP_ALLOC_UAR,
+			     MLX5_CMD_OP_DEALLOC_UAR);
+	if (err)
+		return err;
+
+	err = mlx5_create_eq(nic, &mdev->pages_eq, 0,
+			     BIT(MLX5_EVENT_TYPE_PAGE_REQUEST));
+	if (err)
+		return err;
+	mlx5_eq_update_ci(nic, &mdev->pages_eq, false);
+	return 0;
+}
+
+/* Setup and teardown of the function */
+
+/* Another function can have asked for a reset of the whole card */
+static int mlx5_wait_sw_reset(struct bpf_nic *nic)
+{
+	int err;
+
+	if (mlx5_get_nic_state(nic) != MLX5_INITIAL_SEG_NIC_INTERFACE_SW_RESET)
+		return 0;
+
+	for (u32 ms = 0; ms < MLX5_SW_RESET_MS; ms += 20) {
+		if (!mlx5_has_fatal_error(nic))
+			break;
+		err = bpf_nic_sleep(nic, 20 * USEC_PER_MSEC);
+		if (err)
+			return err;
+	}
+	/* That reset wipes config space. Fail, and the kernel restores it. */
+	return -ENETRESET;
+}
+
+static int mlx5_wait_fw_init(struct bpf_nic *nic)
+{
+	u32 val;
+	int err;
+
+	for (u32 ms = 2; ms <= MLX5_FW_INIT_MS; ms += 2) {
+		val = mlx5_read(nic, MLX5_ISEG_INITIALIZING);
+		if (!(val & MLX5_INITIALIZING))
+			return 0;
+		err = bpf_nic_sleep(nic, 2 * USEC_PER_MSEC);
+		if (err)
+			return err;
+		if (val == ~0U && ms >= MLX5_PCI_GONE_MS)
+			break;
+	}
+	return -EBUSY;
+}
+
+/* Wait for a heartbeat. If there is none, let the first command time out. */
+static int mlx5_wait_vital(struct bpf_nic *nic)
+{
+	u32 count, last = 0;
+	int err;
+
+	for (u32 ms = 0; ms < MLX5_VITAL_MS; ms += 5) {
+		count = mlx5_read(nic, MLX5_ISEG_HEALTH_COUNTER);
+		if (count != ~0U && mlx5_wants_reset(nic))
+			return -ETIME;
+		if (count && count != ~0U) {
+			if (last && count != last)
+				break;
+			last = count;
+		}
+		err = bpf_nic_sleep(nic, 5 * USEC_PER_MSEC);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
+static int mlx5_alloc_cmd(struct bpf_nic *nic, struct mlx5_cmd __arena *cmd,
+			  void __arena *cmdq, u32 index, u32 log_stride)
+{
+	u32 size = MLX5_CMD_BLOCKS * sizeof(struct mlx5_cmd_prot_block);
+
+	cmd->index = index;
+	cmd->lay = cmdq + (index << log_stride);
+	cmd->in_blocks = dma_alloc(nic, size);
+	cmd->out_blocks = dma_alloc(nic, size);
+	return cmd->in_blocks && cmd->out_blocks ? 0 : -ENOMEM;
+}
+
+static int mlx5_cmd_enable(struct bpf_nic *nic, void __arena *cmdq)
+{
+	u32 val = mlx5_read(nic, MLX5_ISEG_CMDQ_ADDR_L_SZ);
+	u32 log_stride = FIELD_GET(MLX5_LOG_CMDQ_STRIDE, val);
+	u32 log_size = FIELD_GET(MLX5_LOG_CMDQ_SIZE, val);
+	int err;
+
+	val = mlx5_read(nic, MLX5_ISEG_CMDIF_REV_FW_SUB);
+	if (FIELD_GET(MLX5_CMDIF_REV, val) != CMD_IF_REV ||
+	    !log_size || log_size > MLX5_LOG_MAX_COMMANDS ||
+	    BIT(log_stride) < sizeof(struct mlx5_cmd_layout) ||
+	    log_size + log_stride > MLX5_ADAPTER_PAGE_SHIFT)
+		return -EINVAL;
+
+	err = mlx5_alloc_cmd(nic, &mdev->cmd, cmdq, 0, log_stride);
+	if (err)
+		return err;
+	/* MANAGE_PAGES has an entry of its own, see mlx5_cmd_run() */
+	err = mlx5_alloc_cmd(nic, &mdev->pages_cmd, cmdq, BIT(log_size) - 1,
+			     log_stride);
+	if (err)
+		return err;
+
+	mlx5_write(nic, MLX5_ISEG_CMDQ_ADDR_H, dma_addr(cmdq) >> 32);
+	mlx5_write(nic, MLX5_ISEG_CMDQ_ADDR_L_SZ, dma_addr(cmdq));
+	return 0;
+}
+
+/* Wait for the firmware, and set up the command queue */
+static int mlx5_start_cmds(struct bpf_nic *nic, void __arena *cmdq)
+{
+	u32 val = mlx5_read(nic, MLX5_ISEG_INITIALIZING);
+	int err;
+
+	/* Refuse to run on the CPU of a BlueField: function 0 is the host */
+	if (val != ~0U && (val & MLX5_EMBEDDED_CPU))
+		return -ENODEV;
+
+	err = mlx5_wait_sw_reset(nic);
+	if (err)
+		return err;
+	err = mlx5_wait_fw_init(nic);
+	if (err)
+		return err;
+	err = mlx5_wait_vital(nic);
+	if (err)
+		return err;
+	err = mlx5_cmd_enable(nic, cmdq);
+	if (err)
+		return err;
+	return mlx5_wait_fw_init(nic);
+}
+
+static int mlx5_set_issi(struct bpf_nic *nic)
+{
+	void __arena *in, *out = &mdev->cmd.out;
+	u32 supported;
+	int err;
+
+	mlx5_cmd_init(MLX5_CMD_OP_QUERY_ISSI, MLX5_ST_SZ_BYTES(query_issi_in));
+	err = mlx5_cmd_query(nic, MLX5_ST_SZ_BYTES(query_issi_out));
+	if (err)
+		return err;
+	supported = MLX5_GET(query_issi_out, out, supported_issi_dw0);
+	if (!(supported & BIT(MLX5_ISSI)))
+		return -EOPNOTSUPP;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_SET_ISSI, MLX5_ST_SZ_BYTES(set_issi_in));
+	MLX5_SET(set_issi_in, in, current_issi, MLX5_ISSI);
+	return mlx5_cmd_exec(nic);
+}
+
+static int mlx5_function_enable(struct bpf_nic *nic, bool is_vf)
+{
+	int err;
+
+	mlx5_cmd_init(MLX5_CMD_OP_ENABLE_HCA, MLX5_ST_SZ_BYTES(enable_hca_in));
+	err = mlx5_cmd_exec(nic);
+	if (err)
+		return err;
+	mdev->enabled = true;
+
+	err = mlx5_set_issi(nic);
+	if (err)
+		return err;
+	err = mlx5_satisfy_startup_pages(nic, true);
+	if (err || is_vf)
+		return err;
+
+	/* A register of zeroes means that the host is little endian */
+	mlx5_reg_init(MLX5_REG_HOST_ENDIANNESS, MLX5_HOST_ENDIANNESS_SZ, true);
+	return mlx5_reg_exec(nic);
+}
+
+static int mlx5_get_caps(struct bpf_nic *nic, u16 type, u16 mode,
+			 void __arena *caps)
+{
+	void __arena *in, *out = &mdev->cmd.out;
+	int err;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_QUERY_HCA_CAP,
+			   MLX5_ST_SZ_BYTES(query_hca_cap_in));
+	MLX5_SET(query_hca_cap_in, in, op_mod, type << 1 | mode);
+	err = mlx5_cmd_query(nic, MLX5_ST_SZ_BYTES(query_hca_cap_out));
+	if (err)
+		return err;
+
+	arena_memcpy(caps, MLX5_ADDR_OF(query_hca_cap_out, out, capability),
+		     sizeof(mdev->caps.gen));
+	return 0;
+}
+
+static int mlx5_set_caps(struct bpf_nic *nic)
+{
+	void __arena *in, *cap;
+	int err;
+
+	err = mlx5_get_caps(nic, MLX5_CAP_GENERAL, HCA_CAP_OPMOD_GET_CUR,
+			    mdev->caps.gen);
+	if (err)
+		return err;
+	err = mlx5_get_caps(nic, MLX5_CAP_GENERAL, HCA_CAP_OPMOD_GET_MAX,
+			    mdev->caps.gen_max);
+	if (err)
+		return err;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_SET_HCA_CAP,
+			   MLX5_ST_SZ_BYTES(set_hca_cap_in));
+	cap = MLX5_ADDR_OF(set_hca_cap_in, in, capability);
+	arena_memcpy(cap, mdev->caps.gen, sizeof(mdev->caps.gen));
+	MLX5_SET(cmd_hca_cap, cap, cmdif_checksum, 0);
+	MLX5_SET(cmd_hca_cap, cap, log_uar_page_sz, 0);
+	MLX5_SET(cmd_hca_cap, cap, cache_line_128byte, 0);
+	MLX5_SET(cmd_hca_cap, cap, abs_native_port_num,
+		 MLX5_CAP_GEN_MAX(mdev, abs_native_port_num));
+	if (MLX5_CAP_GEN_MAX(mdev, num_vhca_ports))
+		MLX5_SET(cmd_hca_cap, cap, num_vhca_ports,
+			 MLX5_CAP_GEN_MAX(mdev, num_vhca_ports));
+
+	/* The driver has no RDMA. Do not spend pages on its tables. */
+	MLX5_SET(cmd_hca_cap, cap, pkey_table_size, 0);
+	MLX5_SET(cmd_hca_cap, cap, log_max_qp,
+		 min(MLX5_CAP_GEN_MAX(mdev, log_max_qp), MLX5_LOG_MAX_QP));
+	if (MLX5_CAP_GEN(mdev, roce_rw_supported))
+		MLX5_SET(cmd_hca_cap, cap, roce, 0);
+	return mlx5_cmd_exec(nic);
+}
+
+static int mlx5_init_hca(struct bpf_nic *nic)
+{
+	void __arena *in;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_INIT_HCA, MLX5_ST_SZ_BYTES(init_hca_in));
+	if (MLX5_CAP_GEN(mdev, sw_owner_id))
+		arena_random(MLX5_ADDR_OF(init_hca_in, in, sw_owner_id),
+			     MLX5_FLD_SZ_BYTES(init_hca_in, sw_owner_id));
+	return mlx5_cmd_exec(nic);
+}
+
+static void mlx5_set_driver_version(struct bpf_nic *nic)
+{
+	static const char version[] = "Linux,bpf_nic,1.0.0";
+	char __arena *string;
+	void __arena *in;
+
+	if (!MLX5_CAP_GEN(mdev, driver_version))
+		return;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_SET_DRIVER_VERSION,
+			   MLX5_ST_SZ_BYTES(set_driver_version_in));
+	string = MLX5_ADDR_OF(set_driver_version_in, in, driver_version);
+	for (u32 i = 0; i < sizeof(version); i++)
+		string[i] = version[i];
+	mlx5_cmd_exec(nic);
+}
+
+/* The netdev has the same offloads for all cards, so check for them */
+static int mlx5_check_caps(struct bpf_nic *nic)
+{
+	int err;
+
+	err = mlx5_get_caps(nic, MLX5_CAP_GENERAL, HCA_CAP_OPMOD_GET_CUR,
+			    mdev->caps.gen);
+	if (err)
+		return err;
+	if (MLX5_CAP_GEN(mdev, port_type) != MLX5_CAP_PORT_TYPE_ETH ||
+	    !MLX5_CAP_GEN(mdev, eth_net_offloads) ||
+	    !MLX5_CAP_GEN(mdev, nic_flow_table))
+		return -EOPNOTSUPP;
+
+	err = mlx5_get_caps(nic, MLX5_CAP_ETHERNET_OFFLOADS,
+			    HCA_CAP_OPMOD_GET_CUR, mdev->caps.eth);
+	if (err)
+		return err;
+	if (!MLX5_CAP_ETH(mdev, csum_cap) || !MLX5_CAP_ETH(mdev, vlan_cap) ||
+	    MLX5_CAP_ETH(mdev, max_lso_cap) < MLX5_LOG_MAX_LSO ||
+	    !MLX5_CAP_ETH(mdev, rss_ind_tbl_cap) ||
+	    !MLX5_CAP_GEN(mdev, striding_rq))
+		return -EOPNOTSUPP;
+	return 0;
+}
+
+static int mlx5_function_open(struct bpf_nic *nic)
+{
+	int err;
+
+	err = mlx5_set_caps(nic);
+	if (err)
+		return err;
+	err = mlx5_satisfy_startup_pages(nic, false);
+	if (err)
+		return err;
+	err = mlx5_init_hca(nic);
+	if (err)
+		return err;
+	mdev->initialized = true;
+
+	mlx5_set_driver_version(nic);
+	return mlx5_check_caps(nic);
+}
+
+/* TEARDOWN_HCA also destroys the objects that an error has left behind */
+static int mlx5_function_teardown(struct bpf_nic *nic)
+{
+	int err;
+
+	mdev->pages_eq.obj.exists = false;
+
+	if (mdev->initialized) {
+		mlx5_cmd_init(MLX5_CMD_OP_TEARDOWN_HCA,
+			      MLX5_ST_SZ_BYTES(teardown_hca_in));
+		err = mlx5_cmd_exec(nic);
+		if (err)
+			return err;
+	}
+	err = mlx5_reclaim_all_pages(nic);
+	if (err)
+		return err;
+
+	mdev->enabled = false;
+	mlx5_cmd_init(MLX5_CMD_OP_DISABLE_HCA,
+		      MLX5_ST_SZ_BYTES(disable_hca_in));
+	return mlx5_cmd_exec(nic);
+}
+
+/* The ops that sleep */
+
+/* The cards of this driver, for probe() and for the loader */
+const u16 pci_vendor = PCI_VENDOR_ID_MELLANOX;
+const u16 pci_devices[] = {
+	MLX5_DEV_ID_CONNECTX6_DX, MLX5_DEV_ID_CONNECTX7, MLX5_DEV_ID_CONNECTX8,
+	MLX5_DEV_ID_BLUEFIELD3, MLX5_DEV_ID_VF,
+};
+
+static bool mlx5_is_supported(const struct bpf_nic_hw *hw)
+{
+	for (u32 i = 0; i < ARRAY_SIZE(pci_devices); i++)
+		if (hw->device == pci_devices[i])
+			return hw->vendor == pci_vendor;
+	return false;
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(mlx5_probe, struct bpf_nic *nic, const struct bpf_nic_hw *hw)
+{
+	void __arena *cmdq;
+	int err;
+
+	mdev = NULL;
+	if (!mlx5_is_supported(hw))
+		return -ENODEV;
+
+	heap_init(hw);
+	cmdq = dma_alloc(nic, MLX5_ADAPTER_PAGE_SIZE);
+	mdev = heap_alloc(sizeof(*mdev));
+	if (!cmdq || !mdev)
+		return -ENOMEM;
+
+	err = mlx5_start_cmds(nic, cmdq);
+	if (err)
+		return err;
+	err = mlx5_function_enable(nic, hw->device == MLX5_DEV_ID_VF);
+	if (err)
+		return err;
+	err = mlx5_function_open(nic);
+	if (err)
+		return err;
+	err = mlx5_start_events(nic);
+	if (err)
+		return err;
+
+	return 0;
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(mlx5_remove, struct bpf_nic *nic)
+{
+	if (!mdev || !mdev->enabled)
+		return 0;
+
+	mlx5_destroy_objs(nic, NULL);
+	return mlx5_function_teardown(nic);
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(mlx5_service, struct bpf_nic *nic)
+{
+	u64 now = bpf_ktime_get_ns();
+
+	mlx5_poll_eq(nic, &mdev->pages_eq, false);
+
+	if (now >= mdev->next_health_poll) {
+		mdev->next_health_poll = now + MLX5_HEALTH_POLL_NS;
+		if (mlx5_has_fatal_error(nic))
+			mdev->lost = true;
+		/* Note the last heartbeat. Only a slow command checks it. */
+		mlx5_poll_heartbeat(nic);
+	}
+
+	if (mdev->lost)
+		return -ENETRESET;
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct bpf_nic_ops driver = {
+	.probe		= (void *)mlx5_probe,
+	.remove		= (void *)mlx5_remove,
+	.service	= (void *)mlx5_service,
+};
diff --git a/drivers/net/bpf_nic/progs/mlx5.h b/drivers/net/bpf_nic/progs/mlx5.h
new file mode 100644
index 000000000000..3a0848fdcdbb
--- /dev/null
+++ b/drivers/net/bpf_nic/progs/mlx5.h
@@ -0,0 +1,264 @@
+/* SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB */
+/*
+ * Registers and layouts of the card, and the state of the driver. Most layouts
+ * come from include/linux/mlx5/mlx5_ifc.h. The other headers there do not
+ * compile for BPF, so this file repeats what the driver needs of them.
+ *
+ * Copyright (c) 2013-2021, Mellanox Technologies. All rights reserved.
+ * Copyright (c) 2021, NVIDIA CORPORATION & AFFILIATES.
+ */
+#ifndef _BPF_NIC_MLX5_H
+#define _BPF_NIC_MLX5_H
+
+#include <linux/stddef.h>
+
+#define HEAP_END	BIT(30)		/* the firmware can take half of it */
+#include "driver.h"
+
+#define BIT_ULL(n)		(1ULL << (n))
+#define BUILD_BUG_ON(cond)	((void)sizeof(char[1 - 2 * !!(cond)]))
+#define DECLARE_FLEX_ARRAY	__DECLARE_FLEX_ARRAY
+#define FIELD_GET(mask, val)	(((val) & (mask)) >> __builtin_ctz(mask))
+
+#define cpu_to_be16		bpf_htons
+#define cpu_to_be32		bpf_htonl
+#define cpu_to_be64		bpf_cpu_to_be64
+#define be16_to_cpu		bpf_ntohs
+#define be32_to_cpu		bpf_ntohl
+#define be64_to_cpu		bpf_be64_to_cpu
+
+#define USEC_PER_MSEC		1000
+#define NSEC_PER_MSEC		1000000ULL
+
+#include "linux/mlx5/mlx5_ifc.h"
+#include "linux/mlx5/mlx5_ifc_macros.h"
+
+/* All layouts are in the arena */
+#undef MLX5_ADDR_OF
+#define MLX5_ADDR_OF(typ, p, fld) \
+	((void __arena *)(p) + MLX5_BYTE_OFF(typ, fld))
+
+#define MLX5_CAP_GEN(mdev, cap) \
+	MLX5_GET(cmd_hca_cap, (mdev)->caps.gen, cap)
+#define MLX5_CAP_GEN_MAX(mdev, cap) \
+	MLX5_GET(cmd_hca_cap, (mdev)->caps.gen_max, cap)
+#define MLX5_CAP_ETH(mdev, cap) \
+	MLX5_GET(per_protocol_networking_offload_caps, (mdev)->caps.eth, cap)
+
+#define PCI_VENDOR_ID_MELLANOX		0x15b3
+#define MLX5_DEV_ID_CONNECTX6_DX	0x101d
+#define MLX5_DEV_ID_VF			0x101e
+#define MLX5_DEV_ID_CONNECTX7		0x1021
+#define MLX5_DEV_ID_CONNECTX8		0x1023
+#define MLX5_DEV_ID_BLUEFIELD3		0xa2dc
+
+/* Registers: struct mlx5_init_seg, at the start of BAR 0 */
+#define MLX5_ISEG_CMDIF_REV_FW_SUB	0x0004
+#define  MLX5_CMDIF_REV			0xffff0000
+#define MLX5_ISEG_CMDQ_ADDR_H		0x0010
+#define MLX5_ISEG_CMDQ_ADDR_L_SZ	0x0014
+#define  MLX5_NIC_IFC			0x00000700
+#define  MLX5_LOG_CMDQ_SIZE		0x000000f0
+#define  MLX5_LOG_CMDQ_STRIDE		0x0000000f
+#define MLX5_ISEG_CMD_DBELL		0x0018
+#define MLX5_ISEG_INITIALIZING		0x01fc
+#define  MLX5_INITIALIZING		0x80000000
+#define  MLX5_EMBEDDED_CPU		0x00800000
+#define MLX5_ISEG_HEALTH_FW_VER		0x0230
+#define MLX5_ISEG_HEALTH_RFR		0x0238
+#define  MLX5_RFR			0x80000000
+#define MLX5_ISEG_HEALTH_SYND		0x023c
+#define  MLX5_SYND			0x00ff0000
+#define MLX5_ISEG_HEALTH_COUNTER	0x1010
+
+/* Registers in a UAR, which is a page of BAR 0 */
+#define MLX5_EQ_DOORBELL_ARM		0x040
+#define MLX5_EQ_DOORBELL		0x048
+#define MLX5_CI_MASK			0xffffff
+#define MLX5_EQN_SHIFT			24
+
+/* Registers of the command ACCESS_REG */
+#define MLX5_REG_HOST_ENDIANNESS	0x7004
+#define MLX5_HOST_ENDIANNESS_SZ		16
+
+/* Capabilities */
+#define MLX5_CAP_GENERAL		0
+#define MLX5_CAP_ETHERNET_OFFLOADS	1
+#define MLX5_LOG_MAX_QP			12
+#define MLX5_LOG_MAX_LSO		16
+
+/* Timeouts */
+#define MLX5_SW_RESET_MS		2000
+#define MLX5_PCI_GONE_MS		2000
+#define MLX5_FW_INIT_MS			60000
+#define MLX5_VITAL_MS			5000
+#define MLX5_CMD_MS			60000
+#define MLX5_HEARTBEAT_MS		6000
+#define MLX5_RECLAIM_MS			1250
+#define MLX5_CMD_POLL_US		5000
+#define MLX5_POLLS_PER_HEARTBEAT	100
+#define MLX5_HEALTH_POLL_NS		(900 * NSEC_PER_MSEC)
+
+/* Pages */
+#define MLX5_ADAPTER_PAGE_SHIFT		12
+#define MLX5_ADAPTER_PAGE_SIZE		BIT(MLX5_ADAPTER_PAGE_SHIFT)
+#define MLX5_MAX_FW_PAGES		BIT(17)
+#define MLX5_FW_CHUNK			(256 * MLX5_ADAPTER_PAGE_SIZE)
+#define MLX5_PAGES_CANT_GIVE		0
+#define MLX5_PAGES_GIVE			1
+#define MLX5_PAGES_TAKE			2
+
+/* The command queue */
+#define CMD_IF_REV			5
+#define CMD_OWNER_HW			1
+#define MLX5_ISSI			1
+#define MLX5_LOG_MAX_COMMANDS		5
+#define MLX5_CMD_INLINE_SIZE		16
+#define MLX5_CMD_DATA_BLOCK_SIZE	512
+#define MLX5_CMD_BLOCKS			16
+#define MLX5_CMD_MAX_PAGES \
+	(MLX5_CMD_BLOCKS * MLX5_CMD_DATA_BLOCK_SIZE / sizeof(__be64))
+#define MLX5_CMD_MAX_WARNINGS		64
+
+struct mlx5_cmd_layout {
+	u8	type;
+	u8	rsvd0[3];
+	__be32	inlen;
+	__be64	in_ptr;
+	u8	in[MLX5_CMD_INLINE_SIZE];
+	u8	out[MLX5_CMD_INLINE_SIZE];
+	__be64	out_ptr;
+	__be32	outlen;
+	u8	token;
+	u8	sig;
+	u8	rsvd1;
+	u8	status_own;
+};
+
+struct mlx5_cmd_prot_block {
+	u8	data[MLX5_CMD_DATA_BLOCK_SIZE];
+	u8	rsvd0[48];
+	__be64	next;
+	__be32	block_num;
+	u8	rsvd1;
+	u8	token;
+	u8	ctrl_sig;
+	u8	sig;
+	u8	pad[448];	/* blocks are aligned to 1K */
+};
+
+/* Event queues */
+#define MLX5_LOG_EQ_SIZE		8
+#define MLX5_EQ_SIZE			BIT(MLX5_LOG_EQ_SIZE)
+#define MLX5_EQ_POLLING_BUDGET		64
+#define MLX5_EQE_OWNER_INIT_VAL		1
+#define EC_FUNCTION_MASK		BIT(31)
+
+struct mlx5_eqe {
+	u8	rsvd0;
+	u8	type;
+	u8	rsvd1[30];
+	__be32	function;	/* of a request for pages */
+	__be32	num_pages;
+	u8	rsvd2[16];
+	__be32	cqn;		/* the CQ that has completions */
+	u8	rsvd3[3];
+	u8	owner;
+};
+
+/* The rest is the state of the driver. Counters of rings are free running. */
+
+/* Something that a command has created in the card */
+struct mlx5_obj {
+	struct mlx5_obj __arena *prev;
+	u32 id;
+	u16 destroy_opcode;
+	bool exists;
+};
+
+/* The input or the output of a command */
+struct mlx5_cmd_msg {
+	u8 first[MLX5_CMD_INLINE_SIZE];
+	u8 rest[MLX5_CMD_BLOCKS][MLX5_CMD_DATA_BLOCK_SIZE];
+};
+
+/* An entry of the command queue, and its two mailboxes */
+struct mlx5_cmd {
+	struct mlx5_cmd_layout __arena *lay;
+	struct mlx5_cmd_prot_block __arena *in_blocks;
+	struct mlx5_cmd_prot_block __arena *out_blocks;
+	u32 index;
+	u32 inlen;
+	struct mlx5_cmd_msg in;
+	struct mlx5_cmd_msg out;
+};
+
+struct mlx5_eq {
+	struct mlx5_obj obj;
+	struct mlx5_eqe __arena *eqes;
+	u32 cons_index;
+};
+
+struct mlx5_dev {
+	bool enabled;		/* from ENABLE_HCA to DISABLE_HCA */
+	bool initialized;	/* INIT_HCA has run */
+	bool lost;		/* no command can run until the next reset */
+	u32 health_counter;
+	u64 last_heartbeat;
+	u64 next_health_poll;
+
+	/* The driver needs only the start of each */
+	struct {
+		u32 gen[MLX5_ST_SZ_DW(cmd_hca_cap)];
+		u32 gen_max[MLX5_ST_SZ_DW(cmd_hca_cap)];
+		u32 eth[MLX5_ST_SZ_DW(cmd_hca_cap)];
+	} caps;
+
+	struct mlx5_obj __arena *last_obj;
+	struct mlx5_obj uar;
+	struct mlx5_eq pages_eq;	/* polled, never armed */
+
+	/* pages_cmd can run while cmd does, see mlx5_cmd_run() */
+	struct mlx5_cmd cmd;
+	struct mlx5_cmd pages_cmd;
+	u32 cmd_failures;
+	u8 token;
+
+	u32 func_id;
+	u32 fw_pages;
+	u32 num_free_pages;
+	__be64 free_pages[MLX5_MAX_FW_PAGES];
+};
+
+/*
+ * For ops that sleep. Global functions are verified once. The loops make many
+ * trips. With may_goto they could be cancelled in a slow op. A loop with
+ * bpf_for() gets no may_goto.
+ */
+__weak __noinline void arena_memset(void __arena *dst, u8 val, u32 len)
+{
+	u8 __arena *to = dst;
+	u32 i;
+
+	bpf_for(i, 0, len)
+		to[i] = val;
+}
+
+__weak __noinline void arena_memcpy(void __arena *dst, const void __arena *src,
+				    u32 len)
+{
+	const u8 __arena *from = src;
+	u8 __arena *to = dst;
+	u32 i;
+
+	bpf_for(i, 0, len)
+		to[i] = from[i];
+}
+
+static inline void arena_random(u32 __arena *dst, u32 len)
+{
+	for (u32 i = 0; i < len / sizeof(*dst); i++)
+		dst[i] = bpf_get_prandom_u32();
+}
+
+#endif /* _BPF_NIC_MLX5_H */
