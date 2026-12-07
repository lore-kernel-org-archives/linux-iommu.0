Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677230;
	b=JYE6I2HbPm38qvbBQDcvPHh8m/oTtQbz2KgsqL2oqUyDjZ2yacZF1wZ52YdodI2g7cmP
	 Zdo2DbTxa3UGlxIRmr3hKYsis//vNKXOobKR4/L9gP+WeckCqOZs9EdAovX/fTViHGGbr
	 cLdwtlnbWwYzLtJErJOIL03V7TKKZBtavPhpfQQQ6jhs16wNXKYYdOX0vhuRPmluJp53s
	 1GuwtZkguMMmyXxv2FOhClnPFZyQ8R6RRAc0xCqEBoIJjHhx1ZrDInZzNZjFQi/UQAsKr
	 0clB/X90jRQMGcb93iGad2e2ff81dxRQeCTmB2zvcmTRX3z0W9aKAYUVChv6OUn/CAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Umx38CJIezTzWWeq+yIyEC8aUXmcBb50dCD9OEEzvvE=;
	b=ZVmUVYddrXZ89yN+5eGAJZQ4QEpnUV7yp09wHWzrRzFIFQzjy9ID3WkSw29dEv6u9cqo
	 4IFzBAoLuLRcHUy72ywMRRtqVZyVfg0lMprZsTz32dhey/0faaTiglKKrUuJcO98CbTD1
	 D7WJeF9vUQ7JnP9FQ6fHtG3o3ojFTizzwQma+/hvzFaiWyJnK9ps8gHgG+G8myEEQJsrr
	 6htXs9/vVG2VA8gcYDRf0TjLfNYZbEzEQZxoD99kQ4PiFalSMZRNO848jjTvWgMXnwfNi
	 FqFLzJhUFRAfnMRWGNuI2Gip0A7fWvnqILEpJQ69XWJXRM8SJMoR3dHmydP/t28eTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJAfiAGr;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24C7606A33E
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24C7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJAfiAGr
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0621eec70so30469985ad.2
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677228; x=1797282028; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Umx38CJIezTzWWeq+yIyEC8aUXmcBb50dCD9OEEzvvE=;
        b=oJAfiAGr80VzMgWdAWOzUEHsM01syanfdBa0uhnAxiUW87JZKtd3FXDI6+e4B+cqtU
         8L+Nh/b5ymfa1eGUvmib122/5x4SiSmNO3IH/C83DGZQ939rNanlSY0E0SkBQKUib0tk
         c85L1+zT7bhTUBtQTAZMTIl+zf+ETbLGFIIVkRUAhgRp1usMlwMicTdM0umq2zV7Wv7V
         sYCI2PXO67gKA+JQ0kCdRDDjVgIMqrNps5UMG8vjaCv70HgsBe9DAzGNymwZT7NXGqNe
         leC6mGUH+l807Pbw4BgjxQ0ENL4oha6Etv3jj3aMMEiEEXOarH5+CmA4EHvTJ+ZFKuXp
         ARWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677228; x=1797282028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Umx38CJIezTzWWeq+yIyEC8aUXmcBb50dCD9OEEzvvE=;
        b=1Bw/mVU4kXlynw/UAITMqjXD5LmlWDf3Qr4SX7No+eIReRpy5/TtDIbgLTcYiXTi0/
         PfI72vY7BQzPMDI8hbc5rFs/yBiWq8cZbrIVNUf8meyDYNEsnX0maah7tfgpGVz6PZjQ
         8UaZmC+TFTWEG5aM2fqFlGb6jjmJ2cVJUVTESTf3D72vJZVxyddup+kYmtpK+airy1he
         V+9XUL/7W+tJDDgk3v0dSDRiXLkzB6uMR7UDqdZVx+ZEzhAvEUXf+qL//59nrbDO2FWj
         b4KqfQbCD+C1A0LaS1+JRYfMyRHtYr11850IreAXwmULdCMT6LJ6auZAfSP5oQOlakMJ
         bdmQ==
X-Forwarded-Encrypted: i=1; AL+hErFXKLqV+WsW4kGh0ayQLXFwwzMR2znnRwFJ410GmaCI9LGJ4usspx8hfpVHAvieJot8OJiZSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/EjH+aCrYxPYgxOqWjafP9XII3Z2n3Ldk44LZh7X/ggR8u9sR
	/UCQ5bdhAfC8Zr12aTFaM6GlWZlZjkmIiLC6UBdKBiOnl+pLal86WzVBIqDE2Q==
X-Gm-Gg: AZFdTZeIa8WfNWdXU/Lo4d4TZTJXx5ZEa21fr/kiF9EDqEpkt8iIljiFwWe4D/5mVTd
	7w6l/NknbPiYlK2PsCwqeMqtgZ3IEt3Vkq6Fg66liEEAXF5H35ZZqK4F/KsvHIqLulF9ZHK+dCq
	opqXX1hBZPYiG3hFerDCFCqABPagjlKdkkbtVNmAjOEQ4PdrIuhjgG2LhF12BvTTJkcOYCPZbxn
	+huZMAAJX0h/bDSpeNtLMtkpfoS7OyXrgbr4f/Gkq4chT2oqVVSz9NvY2HRvY8KYEbUzvA2gXCo
	0KmZX8UfJq36G4yHt5h4qXh1rFsD3FoBrTar7L/jAgChNe2VfKT9IbXV4k0SWasGKvyns3zjpju
	prnU7gsRCJeKAHiqUEfdrgMTCrBOp2RfvZs1L9v9tiYdjsb6rdl91StaT3vvKe4jGaNlo7I/Ps4
	iKiQ2J5+5IGKlDZYpr8DbLf2ZUXxeJQI0XaxrXJkIG6p+KRi4N0XH1Eb3DITRir0M+1N0Hw79xI
	2JvkWbPL9TUfMudZm1sd4+XcFSet5SZKzvuNKIRADP6lMoGygxri/QfDK3v1l6Vy7dt7y2HydwD
	A8TJaA+DyaJ6SiF+c2/CFjmIrNjwe79aF5Um+IC25G3p+A4bH/tfEQwhmf3ELTxGIOFIrf/mZeI
	giIoaV/eFVucFJfCN+bPdYBeUwXRskEha0OwqoDP0VJo4acFjTOQ7hgFpMYyvIt9BexJlxoKpNw
	==
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a90:7f3a with SMTP id 98e67ed59e1d1-3b5e0699768mr11842049a91.55.1796677228023;
        Mon, 07 Dec 2026 13:00:28 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c8fasm819876a91.5.2026.12.07.13.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:00:27 -0800 (PST)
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
Subject: [PATCH bpf-next 12/12] net: bpf_nic: mlx5: Add steering, RSS and the port
Date: Mon,  7 Dec 2026 20:58:58 +0000
Message-ID: <20261207205900.4033348-13-alexei.starovoitov@gmail.com>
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

Tell the card which frames to receive, and on which queue:

  frame -> L2 table -> TTC table -> TIR -> RQT -> RQ
           our         type of      RSS    queue
           address?    traffic      hash   number

configure() sets the MTU, and adds and deletes rules of the L2 table. VLANs
are not filtered. service() handles events from the card, and reports the
link and its speed. It returns an error if a queue has failed.

Another function can own the port, and a VF can lack the right to change
its vport. Ignore such errors. Otherwise the kernel would restart the
driver for ever. Two errors are not ignored: a jumbo MTU that the port
refuses, and loopback that cannot be turned off.

The driver is complete. Load it in test_progs too.

It was tested on a VF of a BlueField-3, in an arm64 guest with 64K pages,
with IPv6 and an MTU of 1500. Other setups, a PF too, were tested only on
a software model.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 drivers/net/bpf_nic/progs/mlx5.bpf.c          | 745 ++++++++++++++++++
 drivers/net/bpf_nic/progs/mlx5.h              | 104 +++
 .../selftests/bpf/prog_tests/bpf_nic.c        |   2 +
 .../selftests/bpf/progs/bpf_nic_mlx5.c        |   5 +
 4 files changed, 856 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_nic_mlx5.c

diff --git a/drivers/net/bpf_nic/progs/mlx5.bpf.c b/drivers/net/bpf_nic/progs/mlx5.bpf.c
index 704adb608538..069bd55b15b3 100644
--- a/drivers/net/bpf_nic/progs/mlx5.bpf.c
+++ b/drivers/net/bpf_nic/progs/mlx5.bpf.c
@@ -10,6 +10,7 @@
  * Copyright (c) 2013-2021, Mellanox Technologies. All rights reserved.
  * Copyright (c) 2021, NVIDIA CORPORATION & AFFILIATES.
  */
+#include <linux/in.h>
 #include "mlx5.h"
 
 static struct mlx5_dev __arena *mdev;
@@ -272,6 +273,11 @@ static int mlx5_reg_exec(struct bpf_nic *nic)
 	return mlx5_cmd_query(nic, mdev->cmd.inlen);
 }
 
+static void __arena *mlx5_reg_out(void)
+{
+	return MLX5_ADDR_OF(access_register_out, &mdev->cmd.out, register_data);
+}
+
 /*
  * Objects that the firmware creates, such as rings and tables. A new object can
  * use older ones. So they are on a stack, and the newest is destroyed first.
@@ -313,6 +319,18 @@ static int mlx5_destroy_obj(struct bpf_nic *nic, struct mlx5_obj __arena *obj)
 	/* Commands poll EQs. This one must not poll the EQ that it destroys. */
 	obj->exists = false;
 
+	if (op == MLX5_CMD_OP_DESTROY_FLOW_TABLE) {
+		in = mlx5_cmd_init(op, MLX5_ST_SZ_BYTES(destroy_flow_table_in));
+		MLX5_SET(destroy_flow_table_in, in, table_id, obj->id);
+		return mlx5_cmd_exec(nic);
+	}
+	if (op == MLX5_CMD_OP_DESTROY_FLOW_GROUP) {
+		in = mlx5_cmd_init(op, MLX5_ST_SZ_BYTES(destroy_flow_group_in));
+		MLX5_SET(destroy_flow_group_in, in, table_id, obj->table_id);
+		MLX5_SET(destroy_flow_group_in, in, group_id, obj->id);
+		return mlx5_cmd_exec(nic);
+	}
+
 	in = mlx5_cmd_init(op, MLX5_ST_SZ_BYTES(dealloc_pd_in));
 	MLX5_SET(dealloc_pd_in, in, pd, obj->id);
 	return mlx5_cmd_exec(nic);
@@ -527,6 +545,15 @@ static void mlx5_handle_event(struct bpf_nic *nic, struct mlx5_eqe __arena *eqe)
 		else
 			mlx5_give_pages(nic, function, npages);
 		break;
+	case MLX5_EVENT_TYPE_CQ_ERROR:
+	case MLX5_EVENT_TYPE_WQ_CATAS_ERROR:
+	case MLX5_EVENT_TYPE_WQ_INVAL_REQ_ERROR:
+	case MLX5_EVENT_TYPE_WQ_ACCESS_ERROR:
+		mdev->queue_error = true;
+		break;
+	case MLX5_EVENT_TYPE_PORT_CHANGE:
+		mdev->link_changed = true;
+		break;
 	}
 }
 
@@ -552,6 +579,7 @@ __weak __noinline void mlx5_poll_eq(struct bpf_nic *nic __arg_trusted,
 static void mlx5_poll_events(struct bpf_nic *nic)
 {
 	mlx5_poll_eq(nic, &mdev->pages_eq, false);
+	mlx5_poll_eq(nic, &mdev->async_eq, false);
 }
 
 /* A command that creates a ring ends with the list of its pages */
@@ -596,6 +624,9 @@ static int mlx5_start_events(struct bpf_nic *nic)
 	int err;
 
 	err = mlx5_alloc_eq(nic, &mdev->pages_eq);
+	if (err)
+		return err;
+	err = mlx5_alloc_eq(nic, &mdev->async_eq);
 	if (err)
 		return err;
 
@@ -876,6 +907,10 @@ static int mlx5_check_caps(struct bpf_nic *nic)
 	    !MLX5_CAP_GEN(mdev, nic_flow_table))
 		return -EOPNOTSUPP;
 
+	err = mlx5_get_caps(nic, MLX5_CAP_FLOW_TABLE, HCA_CAP_OPMOD_GET_CUR,
+			    mdev->caps.flow_table);
+	if (err)
+		return err;
 	err = mlx5_get_caps(nic, MLX5_CAP_ETHERNET_OFFLOADS,
 			    HCA_CAP_OPMOD_GET_CUR, mdev->caps.eth);
 	if (err)
@@ -913,6 +948,7 @@ static int mlx5_function_teardown(struct bpf_nic *nic)
 	int err;
 
 	mdev->pages_eq.obj.exists = false;
+	mdev->async_eq.obj.exists = false;
 
 	if (mdev->initialized) {
 		mlx5_cmd_init(MLX5_CMD_OP_TEARDOWN_HCA,
@@ -1358,6 +1394,7 @@ static int mlx5_query_vport(struct bpf_nic *nic)
 {
 	u32 outlen = MLX5_ST_SZ_BYTES(query_nic_vport_context_out);
 	void __arena *ctx, *out = &mdev->cmd.out;
+	__be64 __arena *addr;
 	int err;
 
 	mlx5_cmd_init(MLX5_CMD_OP_QUERY_NIC_VPORT_CONTEXT,
@@ -1368,6 +1405,8 @@ static int mlx5_query_vport(struct bpf_nic *nic)
 
 	ctx = MLX5_ADDR_OF(query_nic_vport_context_out, out, nic_vport_context);
 	mlx5_set_min_inline(ctx);
+	addr = MLX5_ADDR_OF(nic_vport_context, ctx, permanent_address);
+	mdev->perm_addr = be64_to_cpu(*addr) & MLX5_ADDR_BROADCAST;
 	return 0;
 }
 
@@ -1658,6 +1697,648 @@ static void mlx5_update_missed(struct bpf_nic *nic)
 	mdev->out_of_buffer = count;
 }
 
+/* The port, which functions share, and the vport of this function */
+
+static int mlx5_query_max_mtu(struct bpf_nic *nic)
+{
+	void __arena *reg;
+	u32 mtu;
+	int err;
+
+	reg = mlx5_reg_init(MLX5_REG_PMTU, MLX5_ST_SZ_BYTES(pmtu_reg), false);
+	MLX5_SET(pmtu_reg, reg, local_port, 1);
+	err = mlx5_reg_exec(nic);
+	if (err)
+		return err;
+
+	mtu = MLX5_GET(pmtu_reg, mlx5_reg_out(), max_mtu);
+	mdev->max_mtu = mtu - min(mtu, MLX5E_ETH_HARD_MTU);
+	return 0;
+}
+
+static void __arena *mlx5_modify_vport_init(void)
+{
+	return mlx5_cmd_init(MLX5_CMD_OP_MODIFY_NIC_VPORT_CONTEXT,
+			     MLX5_ST_SZ_BYTES(modify_nic_vport_context_in));
+}
+
+static int mlx5_set_mtu(struct bpf_nic *nic, u32 mtu)
+{
+	u32 hw_mtu = mtu + MLX5E_ETH_HARD_MTU;
+	void __arena *in, *reg;
+
+	if (mtu == mdev->mtu)
+		return 0;
+
+	reg = mlx5_reg_init(MLX5_REG_PMTU, MLX5_ST_SZ_BYTES(pmtu_reg), true);
+	MLX5_SET(pmtu_reg, reg, local_port, 1);
+	MLX5_SET(pmtu_reg, reg, admin_mtu, hw_mtu);
+	/* Another function can own the port. Standard frames pass anyway. */
+	if (mlx5_reg_exec(nic) && mtu > ETH_DATA_LEN)
+		return -EINVAL;
+
+	in = mlx5_modify_vport_init();
+	MLX5_SET(modify_nic_vport_context_in, in, field_select.mtu, 1);
+	MLX5_SET(modify_nic_vport_context_in, in, nic_vport_context.mtu,
+		 hw_mtu);
+	mlx5_cmd_exec(nic);	/* a VF may lack the right */
+
+	mdev->mtu = mtu;
+	return 0;
+}
+
+/* Do not receive the frames that this function sends */
+static int mlx5_disable_local_lb(struct bpf_nic *nic)
+{
+	void __arena *in, *ctx;
+
+	if (!MLX5_CAP_GEN(mdev, disable_local_lb_mc) ||
+	    !MLX5_CAP_GEN(mdev, disable_local_lb_uc))
+		return 0;
+
+	in = mlx5_modify_vport_init();
+	MLX5_SET(modify_nic_vport_context_in, in,
+		 field_select.disable_mc_local_lb, 1);
+	MLX5_SET(modify_nic_vport_context_in, in,
+		 field_select.disable_uc_local_lb, 1);
+	ctx = MLX5_ADDR_OF(modify_nic_vport_context_in, in, nic_vport_context);
+	MLX5_SET(nic_vport_context, ctx, disable_mc_local_lb, 1);
+	MLX5_SET(nic_vport_context, ctx, disable_uc_local_lb, 1);
+	return mlx5_cmd_exec(nic);
+}
+
+/* Ignore errors, since another function can own the port */
+static void mlx5_set_admin_state(struct bpf_nic *nic, bool up)
+{
+	void __arena *in, *reg;
+
+	reg = mlx5_reg_init(MLX5_REG_PAOS, MLX5_ST_SZ_BYTES(paos_reg), true);
+	MLX5_SET(paos_reg, reg, local_port, 1);
+	MLX5_SET(paos_reg, reg, ase, 1);
+	MLX5_SET(paos_reg, reg, admin_status,
+		 up ? MLX5_PORT_UP : MLX5_PORT_DOWN);
+	mlx5_reg_exec(nic);
+
+	if (!MLX5_CAP_GEN(mdev, eswitch_manager) ||
+	    !MLX5_CAP_GEN(mdev, uplink_follow))
+		return;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_MODIFY_VPORT_STATE,
+			   MLX5_ST_SZ_BYTES(modify_vport_state_in));
+	MLX5_SET(modify_vport_state_in, in, op_mod,
+		 MLX5_VPORT_STATE_OP_MOD_UPLINK);
+	MLX5_SET(modify_vport_state_in, in, admin_state,
+		 up ? MLX5_VPORT_ADMIN_STATE_AUTO :
+		      MLX5_VPORT_ADMIN_STATE_DOWN);
+	mlx5_cmd_exec(nic);
+}
+
+/* In Mb/s, by enum mlx5e_ext_link_mode */
+static const u32 mlx5_link_speeds[] = {
+	[0]		= 100,
+	[1]		= 1000,
+	[3]		= 5000,
+	[4]		= 10000,
+	[5]		= 40000,
+	[6]		= 25000,
+	[7 ... 8]	= 50000,
+	[9 ... 11]	= 100000,
+	[12 ... 14]	= 200000,
+	[15 ... 17]	= 400000,
+	[19 ... 20]	= 800000,
+	[23]		= 1600000,
+};
+
+static u32 mlx5_query_speed(struct bpf_nic *nic)
+{
+	void __arena *reg;
+	u32 modes;
+
+	reg = mlx5_reg_init(MLX5_REG_PTYS, MLX5_ST_SZ_BYTES(ptys_reg), false);
+	MLX5_SET(ptys_reg, reg, local_port, 1);
+	MLX5_SET(ptys_reg, reg, proto_mask, MLX5_PTYS_EN);
+	if (mlx5_reg_exec(nic))
+		return 0;
+
+	modes = MLX5_GET(ptys_reg, mlx5_reg_out(), ext_eth_proto_oper);
+	if (!modes)
+		return 100 * MLX5_GET(ptys_reg, mlx5_reg_out(), data_rate_oper);
+
+	for (u32 i = 0; i < ARRAY_SIZE(mlx5_link_speeds); i++) {
+		if (modes & BIT(i))
+			return mlx5_link_speeds[i];
+	}
+	return 0;
+}
+
+static void mlx5_update_carrier(struct bpf_nic *nic)
+{
+	u32 state;
+
+	/* Clear it first. The commands below poll events, and can set it. */
+	mdev->link_changed = false;
+
+	mlx5_cmd_init(MLX5_CMD_OP_QUERY_VPORT_STATE,
+		      MLX5_ST_SZ_BYTES(query_vport_state_in));
+	if (mlx5_cmd_query(nic, MLX5_ST_SZ_BYTES(query_vport_state_out)))
+		return;
+
+	state = MLX5_GET(query_vport_state_out, &mdev->cmd.out, state);
+	bpf_nic_set_link(nic, state == VPORT_STATE_UP, mlx5_query_speed(nic));
+}
+
+/*
+ * Steering and RSS. How a frame gets to its queue:
+ *
+ *   frame
+ *     v
+ *   L2 table   does a rule match the address?  --no--> drop
+ *     v
+ *   TTC table  which type of traffic is it?    --not IP--> TIR --> RQ 0
+ *     v
+ *   TIR        hash the headers of that type
+ *     v
+ *   RQT        look up the hash
+ *     v
+ *   RQ         of one channel
+ */
+
+static const struct mlx5_match mlx5_ttc_rules[MLX5_NUM_TT] = {
+	[MLX5_TT_IPV4_TCP]		= { ETH_P_IP,   4, IPPROTO_TCP },
+	[MLX5_TT_IPV6_TCP]		= { ETH_P_IPV6, 6, IPPROTO_TCP },
+	[MLX5_TT_IPV4_UDP]		= { ETH_P_IP,   4, IPPROTO_UDP },
+	[MLX5_TT_IPV6_UDP]		= { ETH_P_IPV6, 6, IPPROTO_UDP },
+	[MLX5_TT_IPV4_IPSEC_AH]		= { ETH_P_IP,   4, IPPROTO_AH },
+	[MLX5_TT_IPV6_IPSEC_AH]		= { ETH_P_IPV6, 6, IPPROTO_AH },
+	[MLX5_TT_IPV4_IPSEC_ESP]	= { ETH_P_IP,   4, IPPROTO_ESP },
+	[MLX5_TT_IPV6_IPSEC_ESP]	= { ETH_P_IPV6, 6, IPPROTO_ESP },
+	[MLX5_TT_IPV4]			= { ETH_P_IP,   4 },
+	[MLX5_TT_IPV6]			= { ETH_P_IPV6, 6 },
+};
+
+static const struct {
+	u32 first;
+	u32 last;
+	struct mlx5_match mask;
+} mlx5_groups[MLX5_NUM_FG] = {
+	[MLX5_FG_ADDRS] = {
+		.first	= 0,
+		.last	= MLX5_MAX_ADDRS - 1,
+		.mask	= { .dmac = MLX5_ADDR_BROADCAST },
+	},
+	[MLX5_FG_ALLMULTI] = {
+		.first	= MLX5_L2_ALLMULTI,
+		.last	= MLX5_L2_ALLMULTI,
+		.mask	= { .dmac = MLX5_ADDR_MULTICAST },
+	},
+	[MLX5_FG_PROMISC] = {
+		.first	= MLX5_L2_PROMISC,
+		.last	= MLX5_L2_PROMISC,
+	},
+	[MLX5_FG_TTC_L4] = {
+		.first	= MLX5_TT_IPV4_TCP,
+		.last	= MLX5_TT_IPV6_IPSEC_ESP,
+		.mask	= { 0xffff, 0xf, 0xff },
+	},
+	[MLX5_FG_TTC_L3] = {
+		.first	= MLX5_TT_IPV4,
+		.last	= MLX5_TT_IPV6,
+		.mask	= { 0xffff, 0xf },
+	},
+	[MLX5_FG_TTC_ANY] = {
+		.first	= MLX5_TT_ANY,
+		.last	= MLX5_TT_ANY,
+	},
+};
+
+static int mlx5_create_rqt(struct bpf_nic *nic)
+{
+	u32 size = BIT(MLX5_CAP_GEN(mdev, log_max_rqt_size));
+	__be32 __arena *rqns;
+	void __arena *in;
+
+	size = min(size, MLX5_RQT_SIZE);
+	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_RQT,
+			   MLX5_ST_SZ_BYTES(create_rqt_in));
+	MLX5_SET(create_rqt_in, in, rqt_context.rqt_max_size, size);
+	MLX5_SET(create_rqt_in, in, rqt_context.rqt_actual_size, size);
+
+	rqns = mlx5_cmd_put(size * sizeof(*rqns));
+	for (u32 i = 0; i < size; i++) {
+		u32 queue = i % mdev->num_channels;
+
+		rqns[i] = cpu_to_be32(mdev->channels[queue].rq.obj.id);
+	}
+	return mlx5_create_obj(nic, &mdev->rqt, MLX5_CMD_OP_DESTROY_RQT);
+}
+
+static void mlx5_set_tir_rss(void __arena *tirc, const struct mlx5_match *rule)
+{
+	u8 proto = rule->ip_protocol;
+	u32 fields = MLX5_HASH_IP;
+	void __arena *sel;
+
+	MLX5_SET(tirc, tirc, disp_type, MLX5_TIRC_DISP_TYPE_INDIRECT);
+	MLX5_SET(tirc, tirc, indirect_table, mdev->rqt.id);
+	MLX5_SET(tirc, tirc, rx_hash_fn, MLX5_RX_HASH_FN_TOEPLITZ);
+	arena_memcpy(MLX5_ADDR_OF(tirc, tirc, rx_hash_toeplitz_key),
+		     mdev->rss_key, sizeof(mdev->rss_key));
+
+	if (proto == IPPROTO_TCP || proto == IPPROTO_UDP)
+		fields = MLX5_HASH_IP_L4PORTS;
+	else if (proto == IPPROTO_AH || proto == IPPROTO_ESP)
+		fields = MLX5_HASH_IP_IPSEC_SPI;
+
+	sel = MLX5_ADDR_OF(tirc, tirc, rx_hash_field_selector_outer);
+	MLX5_SET(rx_hash_field_select, sel, selected_fields, fields);
+	if (rule->ethertype == ETH_P_IPV6)
+		MLX5_SET(rx_hash_field_select, sel, l3_prot_type,
+			 MLX5_L3_PROT_TYPE_IPV6);
+	if (proto == IPPROTO_UDP)
+		MLX5_SET(rx_hash_field_select, sel, l4_prot_type,
+			 MLX5_L4_PROT_TYPE_UDP);
+}
+
+static int mlx5_create_tir(struct bpf_nic *nic, u32 tt)
+{
+	void __arena *in, *tirc;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_TIR,
+			   MLX5_ST_SZ_BYTES(create_tir_in));
+	tirc = MLX5_ADDR_OF(create_tir_in, in, ctx);
+	MLX5_SET(tirc, tirc, transport_domain, mdev->td.id);
+	if (tt == MLX5_TT_ANY)
+		MLX5_SET(tirc, tirc, inline_rqn, mdev->channels[0].rq.obj.id);
+	else
+		mlx5_set_tir_rss(tirc, &mlx5_ttc_rules[tt]);
+	return mlx5_create_obj(nic, &mdev->tirs[tt], MLX5_CMD_OP_DESTROY_TIR);
+}
+
+static int mlx5_create_rss(struct bpf_nic *nic)
+{
+	int err;
+
+	arena_random(mdev->rss_key, sizeof(mdev->rss_key));
+	err = mlx5_create_rqt(nic);
+	if (err)
+		return err;
+
+	for (u32 tt = 0; tt < MLX5_NUM_TT; tt++) {
+		err = mlx5_create_tir(nic, tt);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
+static int mlx5_create_ft(struct bpf_nic *nic, struct mlx5_obj __arena *ft,
+			  u32 level, u32 log_size)
+{
+	void __arena *in, *ctx;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_FLOW_TABLE,
+			   MLX5_ST_SZ_BYTES(create_flow_table_in));
+	ctx = MLX5_ADDR_OF(create_flow_table_in, in, flow_table_context);
+	MLX5_SET(flow_table_context, ctx, level, level);
+	MLX5_SET(flow_table_context, ctx, log_size, log_size);
+	return mlx5_create_obj(nic, ft, MLX5_CMD_OP_DESTROY_FLOW_TABLE);
+}
+
+static int mlx5_set_root_ft(struct bpf_nic *nic, struct mlx5_obj __arena *ft)
+{
+	void __arena *in;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_SET_FLOW_TABLE_ROOT,
+			   MLX5_ST_SZ_BYTES(set_flow_table_root_in));
+	MLX5_SET(set_flow_table_root_in, in, table_id, ft->id);
+	return mlx5_cmd_exec(nic);
+}
+
+static void mlx5_set_match(void __arena *param, const struct mlx5_match *m)
+{
+	void __arena *h = MLX5_ADDR_OF(fte_match_param, param, outer_headers);
+
+	MLX5_SET(fte_match_set_lyr_2_4, h, dmac_47_16, m->dmac >> 16);
+	MLX5_SET(fte_match_set_lyr_2_4, h, dmac_15_0, m->dmac);
+	MLX5_SET(fte_match_set_lyr_2_4, h, ip_protocol, m->ip_protocol);
+	if (MLX5_CAP_FLOWTABLE_NIC_RX(mdev, ft_field_support.outer_ip_version))
+		MLX5_SET(fte_match_set_lyr_2_4, h, ip_version, m->ip_version);
+	else
+		MLX5_SET(fte_match_set_lyr_2_4, h, ethertype, m->ethertype);
+}
+
+static bool mlx5_is_ttc_group(u32 group)
+{
+	return group >= MLX5_FG_TTC_L4;
+}
+
+static int mlx5_create_group(struct bpf_nic *nic, u32 group)
+{
+	const struct mlx5_match *mask = &mlx5_groups[group].mask;
+	struct mlx5_obj __arena *ft, *fg = &mdev->groups[group];
+	void __arena *in;
+
+	ft = mlx5_is_ttc_group(group) ? &mdev->ttc_ft : &mdev->l2_ft;
+	fg->table_id = ft->id;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_CREATE_FLOW_GROUP,
+			   MLX5_ST_SZ_BYTES(create_flow_group_in));
+	MLX5_SET(create_flow_group_in, in, table_id, ft->id);
+	MLX5_SET(create_flow_group_in, in, start_flow_index,
+		 mlx5_groups[group].first);
+	MLX5_SET(create_flow_group_in, in, end_flow_index,
+		 mlx5_groups[group].last);
+	if (mask->dmac || mask->ethertype)
+		MLX5_SET(create_flow_group_in, in, match_criteria_enable,
+			 MLX5_MATCH_OUTER_HEADERS);
+	mlx5_set_match(MLX5_ADDR_OF(create_flow_group_in, in, match_criteria),
+		       mask);
+	return mlx5_create_obj(nic, fg, MLX5_CMD_OP_DESTROY_FLOW_GROUP);
+}
+
+static int mlx5_add_rule(struct bpf_nic *nic, u32 group, u32 index,
+			 const struct mlx5_match *match)
+{
+	u32 dest_type = MLX5_IFC_FLOW_DESTINATION_TYPE_FLOW_TABLE;
+	struct mlx5_obj __arena *fg = &mdev->groups[group];
+	u32 dest_id = mdev->ttc_ft.id;
+	void __arena *in, *ctx, *dest;
+
+	if (mlx5_is_ttc_group(group)) {
+		dest_type = MLX5_IFC_FLOW_DESTINATION_TYPE_TIR;
+		dest_id = mdev->tirs[index].id;
+	}
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_SET_FLOW_TABLE_ENTRY,
+			   MLX5_ST_SZ_BYTES(set_fte_in));
+	MLX5_SET(set_fte_in, in, table_id, fg->table_id);
+	MLX5_SET(set_fte_in, in, flow_index, index);
+
+	ctx = MLX5_ADDR_OF(set_fte_in, in, flow_context);
+	MLX5_SET(flow_context, ctx, group_id, fg->id);
+	MLX5_SET(flow_context, ctx, action, MLX5_FLOW_CONTEXT_ACTION_FWD_DEST);
+	MLX5_SET(flow_context, ctx, destination_list_size, 1);
+	mlx5_set_match(MLX5_ADDR_OF(flow_context, ctx, match_value), match);
+
+	dest = mlx5_cmd_put(MLX5_ST_SZ_BYTES(dest_format_struct));
+	MLX5_SET(dest_format_struct, dest, destination_type, dest_type);
+	MLX5_SET(dest_format_struct, dest, destination_id, dest_id);
+	return mlx5_cmd_exec(nic);
+}
+
+static int mlx5_del_rule(struct bpf_nic *nic, struct mlx5_obj __arena *ft,
+			 u32 index)
+{
+	void __arena *in;
+
+	in = mlx5_cmd_init(MLX5_CMD_OP_DELETE_FLOW_TABLE_ENTRY,
+			   MLX5_ST_SZ_BYTES(delete_fte_in));
+	MLX5_SET(delete_fte_in, in, table_id, ft->id);
+	MLX5_SET(delete_fte_in, in, flow_index, index);
+	return mlx5_cmd_exec(nic);
+}
+
+static u32 mlx5_ttc_group(u32 tt)
+{
+	if (tt == MLX5_TT_ANY)
+		return MLX5_FG_TTC_ANY;
+	return tt < MLX5_TT_IPV4 ? MLX5_FG_TTC_L4 : MLX5_FG_TTC_L3;
+}
+
+/* The L2 table starts empty, configure() fills it */
+static int mlx5_create_steering(struct bpf_nic *nic)
+{
+	int err;
+
+	err = mlx5_create_ft(nic, &mdev->ttc_ft, MLX5_TTC_FT_LEVEL,
+			     MLX5_LOG_TTC_FT_SIZE);
+	if (err)
+		return err;
+	err = mlx5_create_ft(nic, &mdev->l2_ft, MLX5_L2_FT_LEVEL,
+			     MLX5_LOG_L2_FT_SIZE);
+	if (err)
+		return err;
+	err = mlx5_set_root_ft(nic, &mdev->anchor_ft);
+	if (err)
+		return err;
+
+	for (u32 group = 0; group < MLX5_NUM_FG; group++) {
+		err = mlx5_create_group(nic, group);
+		if (err)
+			return err;
+	}
+	for (u32 tt = 0; tt < MLX5_NUM_TT; tt++) {
+		err = mlx5_add_rule(nic, mlx5_ttc_group(tt), tt,
+				    &mlx5_ttc_rules[tt]);
+		if (err)
+			return err;
+		mdev->num_ttc_rules++;
+	}
+	return mlx5_set_root_ft(nic, &mdev->l2_ft);
+}
+
+/* Turn promisc or allmulti on or off: add or delete the one rule of @group */
+static int mlx5_set_wildcard(struct bpf_nic *nic, u32 group,
+			     bool __arena *is_on, bool on)
+{
+	u32 index = mlx5_groups[group].first;
+	int err;
+
+	if (*is_on == on)
+		return 0;
+
+	if (on)
+		err = mlx5_add_rule(nic, group, index,
+				    &mlx5_groups[group].mask);
+	else
+		err = mlx5_del_rule(nic, &mdev->l2_ft, index);
+	if (err)
+		return err;
+
+	*is_on = on;
+	return 0;
+}
+
+/*
+ * MPFS, the switch between the PFs of a port, has to know the unicast addresses
+ * of each PF. Its table is small.
+ */
+static bool mlx5_is_for_mpfs(u32 index, u64 addr)
+{
+	return MLX5_CAP_GEN(mdev, eswitch_manager) &&
+	       !(addr & MLX5_ADDR_MULTICAST) &&
+	       index + 1 < BIT(MLX5_CAP_GEN(mdev, log_max_l2_table));
+}
+
+static int mlx5_find_addr(const u64 __arena *addrs, u64 addr)
+{
+	for (u32 i = 0; i < MLX5_MAX_ADDRS; i++) {
+		if (addrs[i] == addr)
+			return i;
+	}
+	return -ENOENT;
+}
+
+static int mlx5_add_addr(struct bpf_nic *nic, u64 addr)
+{
+	struct mlx5_match match = { .dmac = addr };
+	u32 index = mlx5_find_addr(mdev->addrs, 0);
+	void __arena *in;
+	int err;
+
+	err = mlx5_add_rule(nic, MLX5_FG_ADDRS, index, &match);
+	if (err)
+		return err;
+	mdev->addrs[index] = addr;
+
+	if (mlx5_is_for_mpfs(index, addr)) {
+		in = mlx5_cmd_init(MLX5_CMD_OP_SET_L2_TABLE_ENTRY,
+				   MLX5_ST_SZ_BYTES(set_l2_table_entry_in));
+		MLX5_SET(set_l2_table_entry_in, in, table_index, index);
+		MLX5_SET64(set_l2_table_entry_in, in, mac_address, addr);
+		mlx5_cmd_exec(nic);
+	}
+	return 0;
+}
+
+static int mlx5_del_addr(struct bpf_nic *nic, u32 index)
+{
+	u64 addr = mdev->addrs[index];
+	void __arena *in;
+	int err;
+
+	err = mlx5_del_rule(nic, &mdev->l2_ft, index);
+	if (err)
+		return err;
+	mdev->addrs[index] = 0;
+
+	if (mlx5_is_for_mpfs(index, addr)) {
+		in = mlx5_cmd_init(MLX5_CMD_OP_DELETE_L2_TABLE_ENTRY,
+				   MLX5_ST_SZ_BYTES(delete_l2_table_entry_in));
+		MLX5_SET(delete_l2_table_entry_in, in, table_index, index);
+		mlx5_cmd_exec(nic);
+	}
+	return 0;
+}
+
+/* The rules of the addresses that stay are not touched, so no frame is lost */
+static int mlx5_sync_addrs(struct bpf_nic *nic)
+{
+	u64 addr;
+	int err;
+
+	for (u32 i = 0; i < MLX5_MAX_ADDRS; i++) {
+		addr = mdev->addrs[i];
+		if (!addr || mlx5_find_addr(mdev->new_addrs, addr) >= 0)
+			continue;
+		err = mlx5_del_addr(nic, i);
+		if (err)
+			return err;
+	}
+	for (u32 i = 0; i < MLX5_MAX_ADDRS; i++) {
+		addr = mdev->new_addrs[i];
+		if (!addr || mlx5_find_addr(mdev->addrs, addr) >= 0)
+			continue;
+		err = mlx5_add_addr(nic, addr);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
+static void mlx5_set_vport_list(struct bpf_nic *nic, u32 type, u32 log_max)
+{
+	u64 kind = type == MLX5_NVPRT_LIST_TYPE_MC ? MLX5_ADDR_MULTICAST : 0;
+	void __arena *in, *ctx;
+	__be64 __arena *entry;
+	u32 size = 0;
+
+	in = mlx5_modify_vport_init();
+	for (u32 i = 0; i < MLX5_MAX_ADDRS && size < BIT(log_max); i++) {
+		u64 addr = mdev->new_addrs[i];
+
+		if (!addr || (addr & MLX5_ADDR_MULTICAST) != kind)
+			continue;
+		entry = mlx5_cmd_put(sizeof(*entry));
+		*entry = cpu_to_be64(addr);
+		size++;
+	}
+
+	MLX5_SET(modify_nic_vport_context_in, in,
+		 field_select.addresses_list, 1);
+	ctx = MLX5_ADDR_OF(modify_nic_vport_context_in, in, nic_vport_context);
+	MLX5_SET(nic_vport_context, ctx, allowed_list_type, type);
+	MLX5_SET(nic_vport_context, ctx, allowed_list_size, size);
+	mlx5_cmd_exec(nic);
+}
+
+/* Tell the eswitch what to pass to this function. It is free to refuse. */
+static void mlx5_update_vport(struct bpf_nic *nic)
+{
+	void __arena *in, *ctx;
+
+	mlx5_set_vport_list(nic, MLX5_NVPRT_LIST_TYPE_UC,
+			    MLX5_CAP_GEN(mdev, log_max_current_uc_list));
+	mlx5_set_vport_list(nic, MLX5_NVPRT_LIST_TYPE_MC,
+			    MLX5_CAP_GEN(mdev, log_max_current_mc_list));
+
+	in = mlx5_modify_vport_init();
+	MLX5_SET(modify_nic_vport_context_in, in, field_select.promisc, 1);
+	ctx = MLX5_ADDR_OF(modify_nic_vport_context_in, in, nic_vport_context);
+	MLX5_SET(nic_vport_context, ctx, promisc_mc, mdev->allmulti);
+	MLX5_SET(nic_vport_context, ctx, promisc_all, mdev->promisc);
+	mlx5_cmd_exec(nic);
+}
+
+/* The addresses to receive are in mdev->new_addrs */
+__weak __noinline int mlx5_set_rx_mode(struct bpf_nic *nic __arg_trusted,
+				       bool promisc, bool allmulti)
+{
+	int err;
+
+	err = mlx5_set_wildcard(nic, MLX5_FG_PROMISC, &mdev->promisc, promisc);
+	if (err)
+		return err;
+	err = mlx5_set_wildcard(nic, MLX5_FG_ALLMULTI, &mdev->allmulti,
+				allmulti);
+	if (err)
+		return err;
+	err = mlx5_sync_addrs(nic);
+	if (err)
+		return err;
+
+	mlx5_update_vport(nic);
+	return 0;
+}
+
+/* A table can be destroyed when it is not the root and has no rules */
+static int mlx5_stop_traffic(struct bpf_nic *nic)
+{
+	int err;
+
+	if (mdev->up)
+		mlx5_set_admin_state(nic, false);
+	err = mlx5_set_root_ft(nic, &mdev->anchor_ft);
+	if (err)
+		return err;
+
+	if (mdev->up) {
+		mdev->up = false;
+		arena_memset(mdev->new_addrs, 0, sizeof(mdev->new_addrs));
+		err = mlx5_set_rx_mode(nic, false, false);
+		if (err)
+			return err;
+	}
+
+	for (u32 tt = 0; tt < mdev->num_ttc_rules; tt++) {
+		err = mlx5_del_rule(nic, &mdev->ttc_ft, tt);
+		if (err)
+			return err;
+	}
+	mdev->num_ttc_rules = 0;
+	return 0;
+}
+
 /* The ops that sleep */
 
 /* The cards of this driver, for probe() and for the loader */
@@ -1704,17 +2385,31 @@ int BPF_PROG(mlx5_probe, struct bpf_nic *nic, const struct bpf_nic_hw *hw)
 	if (err)
 		return err;
 
+	err = mlx5_disable_local_lb(nic);
+	if (err)
+		return err;
 	err = mlx5_create_resources(nic);
+	if (err)
+		return err;
+	/* An empty table, to be the root while there is no other */
+	err = mlx5_create_ft(nic, &mdev->anchor_ft, MLX5_ANCHOR_FT_LEVEL, 0);
 	if (err)
 		return err;
 	mdev->last_probe_obj = mdev->last_obj;
 
 	err = mlx5_query_vport(nic);
+	if (err)
+		return err;
+	err = mlx5_query_max_mtu(nic);
 	if (err)
 		return err;
 	err = mlx5_alloc_channels(nic, hw->max_queues);
 	if (err)
 		return err;
+	err = bpf_nic_set_info(nic, mdev->perm_addr, mdev->num_channels,
+			       mdev->max_mtu);
+	if (err)
+		return err;
 
 	return 0;
 }
@@ -1725,6 +2420,10 @@ int BPF_PROG(mlx5_remove, struct bpf_nic *nic)
 	if (!mdev || !mdev->enabled)
 		return 0;
 
+	/* Delete the rules of a failed open(), to free their tables */
+	if (mdev->anchor_ft.exists && mlx5_stop_traffic(nic))
+		return mlx5_function_teardown(nic);
+
 	mlx5_destroy_objs(nic, NULL);
 	return mlx5_function_teardown(nic);
 }
@@ -1734,25 +2433,66 @@ int BPF_PROG(mlx5_open, struct bpf_nic *nic)
 {
 	int err;
 
+	mdev->queue_error = false;
+	err = mlx5_create_eq(nic, &mdev->async_eq, 0,
+			     BIT(MLX5_EVENT_TYPE_PORT_CHANGE) |
+			     BIT(MLX5_EVENT_TYPE_CQ_ERROR) |
+			     BIT(MLX5_EVENT_TYPE_WQ_CATAS_ERROR) |
+			     BIT(MLX5_EVENT_TYPE_WQ_INVAL_REQ_ERROR) |
+			     BIT(MLX5_EVENT_TYPE_WQ_ACCESS_ERROR));
+	if (err)
+		return err;
 	err = mlx5_open_channels(nic);
+	if (err)
+		return err;
+	err = mlx5_create_rss(nic);
+	if (err)
+		return err;
+	err = mlx5_create_steering(nic);
 	if (err)
 		return err;
 
+	mdev->up = true;
+	mlx5_set_admin_state(nic, true);
+	mdev->link_changed = true;	/* no event comes if it was up */
 	return 0;
 }
 
 SEC("struct_ops.s")
 int BPF_PROG(mlx5_close, struct bpf_nic *nic)
 {
+	int err;
+
+	err = mlx5_stop_traffic(nic);
+	if (err)
+		return err;
 	return mlx5_destroy_objs(nic, mdev->last_probe_obj);
 }
 
+SEC("struct_ops.s")
+int BPF_PROG(mlx5_configure, struct bpf_nic *nic,
+	     const struct bpf_nic_config *cfg)
+{
+	int err;
+
+	err = mlx5_set_mtu(nic, cfg->mtu);
+	if (err)
+		return err;
+
+	mdev->new_addrs[0] = cfg->addr;
+	mdev->new_addrs[1] = MLX5_ADDR_BROADCAST;
+	for (u32 i = 0; i < BPF_NIC_MAX_MC; i++)
+		mdev->new_addrs[2 + i] = i < cfg->mc_count ? cfg->mc[i] : 0;
+	return mlx5_set_rx_mode(nic, cfg->promisc, cfg->allmulti);
+}
+
 SEC("struct_ops.s")
 int BPF_PROG(mlx5_service, struct bpf_nic *nic)
 {
 	u64 now = bpf_ktime_get_ns();
 
 	mlx5_poll_eq(nic, &mdev->pages_eq, false);
+	mlx5_poll_eq(nic, &mdev->async_eq, true);
 
 	if (now >= mdev->next_health_poll) {
 		mdev->next_health_poll = now + MLX5_HEALTH_POLL_NS;
@@ -1762,9 +2502,13 @@ int BPF_PROG(mlx5_service, struct bpf_nic *nic)
 		mlx5_poll_heartbeat(nic);
 		mlx5_update_missed(nic);
 	}
+	if (mdev->up && mdev->link_changed)
+		mlx5_update_carrier(nic);
 
 	if (mdev->lost)
 		return -ENETRESET;
+	if (mdev->up && mdev->queue_error)
+		return -EIO;
 	return 0;
 }
 
@@ -1774,6 +2518,7 @@ struct bpf_nic_ops driver = {
 	.remove		= (void *)mlx5_remove,
 	.open		= (void *)mlx5_open,
 	.close		= (void *)mlx5_close,
+	.configure	= (void *)mlx5_configure,
 	.service	= (void *)mlx5_service,
 	.xmit		= (void *)mlx5_xmit,
 	.tx_flush	= (void *)mlx5_tx_flush,
diff --git a/drivers/net/bpf_nic/progs/mlx5.h b/drivers/net/bpf_nic/progs/mlx5.h
index 92d8f3291b4d..54840c648a70 100644
--- a/drivers/net/bpf_nic/progs/mlx5.h
+++ b/drivers/net/bpf_nic/progs/mlx5.h
@@ -50,6 +50,9 @@
 	MLX5_GET(cmd_hca_cap, (mdev)->caps.gen_max, cap)
 #define MLX5_CAP_ETH(mdev, cap) \
 	MLX5_GET(per_protocol_networking_offload_caps, (mdev)->caps.eth, cap)
+#define MLX5_CAP_FLOWTABLE_NIC_RX(mdev, cap) \
+	MLX5_GET(flow_table_nic_cap, (mdev)->caps.flow_table, \
+		 flow_table_properties_nic_receive.cap)
 
 #define PCI_VENDOR_ID_MELLANOX		0x15b3
 #define MLX5_DEV_ID_CONNECTX6_DX	0x101d
@@ -86,12 +89,16 @@
 #define MLX5_EQN_SHIFT			24
 
 /* Registers of the command ACCESS_REG */
+#define MLX5_REG_PMTU			0x5003
+#define MLX5_REG_PTYS			0x5004
+#define MLX5_REG_PAOS			0x5006
 #define MLX5_REG_HOST_ENDIANNESS	0x7004
 #define MLX5_HOST_ENDIANNESS_SZ		16
 
 /* Capabilities */
 #define MLX5_CAP_GENERAL		0
 #define MLX5_CAP_ETHERNET_OFFLOADS	1
+#define MLX5_CAP_FLOW_TABLE		7
 #define MLX5_LOG_MAX_QP			12
 #define MLX5_LOG_MAX_LSO		16
 
@@ -327,12 +334,86 @@ struct mlx5_db {
 	DIV_ROUND_UP(MLX5_INLINE_OFFSET + BPF_NIC_TX_MAX_HDR + \
 		     sizeof(struct mlx5_wqe_data_seg), MLX5_SEND_WQE_BB)
 
+/* The port and the vport */
+#define MLX5E_ETH_HARD_MTU		(ETH_HLEN + VLAN_HLEN + ETH_FCS_LEN)
+#define MLX5_PORT_UP			1
+#define MLX5_PORT_DOWN			2
+#define MLX5_PTYS_EN			BIT(2)
+#define VPORT_STATE_UP			1
+#define MLX5_VPORT_ADMIN_STATE_DOWN	0
+#define MLX5_VPORT_ADMIN_STATE_AUTO	2
+#define MLX5_NVPRT_LIST_TYPE_UC		0
+#define MLX5_NVPRT_LIST_TYPE_MC		1
+
+/* RSS */
+#define MLX5_RQT_SIZE			256
+#define MLX5_RSS_KEY_SIZE	MLX5_FLD_SZ_BYTES(tirc, rx_hash_toeplitz_key)
+#define MLX5_L3_PROT_TYPE_IPV6		1
+#define MLX5_L4_PROT_TYPE_UDP		1
+#define MLX5_HASH_IP			0x03
+#define MLX5_HASH_IP_L4PORTS		0x0f
+#define MLX5_HASH_IP_IPSEC_SPI		0x13
+
+/* Steering. Addresses are in the format of ether_addr_to_u64(). */
+#define MLX5_MATCH_OUTER_HEADERS	BIT(0)
+#define MLX5_ADDR_MULTICAST		0x010000000000
+#define MLX5_ADDR_BROADCAST		0xffffffffffff
+#define MLX5_MAX_ADDRS			(2 + BPF_NIC_MAX_MC)
+
+/* A table can only forward to a higher level */
+#define MLX5_L2_FT_LEVEL		1
+#define MLX5_TTC_FT_LEVEL		2
+#define MLX5_ANCHOR_FT_LEVEL		3
+
+/* The entries of the L2 table: one for each address, then these two */
+#define MLX5_L2_ALLMULTI		MLX5_MAX_ADDRS
+#define MLX5_L2_PROMISC			(MLX5_MAX_ADDRS + 1)
+#define MLX5_LOG_L2_FT_SIZE		8
+
+/* The entries of the TTC table, the classifier of traffic types */
+enum mlx5_traffic_types {
+	MLX5_TT_IPV4_TCP,
+	MLX5_TT_IPV6_TCP,
+	MLX5_TT_IPV4_UDP,
+	MLX5_TT_IPV6_UDP,
+	MLX5_TT_IPV4_IPSEC_AH,
+	MLX5_TT_IPV6_IPSEC_AH,
+	MLX5_TT_IPV4_IPSEC_ESP,
+	MLX5_TT_IPV6_IPSEC_ESP,
+	MLX5_TT_IPV4,
+	MLX5_TT_IPV6,
+	MLX5_TT_ANY,
+	MLX5_NUM_TT,
+};
+
+#define MLX5_LOG_TTC_FT_SIZE		4
+
+/* A flow group is a range of entries that have the same mask */
+enum {
+	MLX5_FG_ADDRS,
+	MLX5_FG_ALLMULTI,
+	MLX5_FG_PROMISC,
+	MLX5_FG_TTC_L4,
+	MLX5_FG_TTC_L3,
+	MLX5_FG_TTC_ANY,
+	MLX5_NUM_FG,
+};
+
+/* The value of an entry, or the mask of a group */
+struct mlx5_match {
+	u16 ethertype;
+	u8 ip_version;
+	u8 ip_protocol;
+	u64 dmac;
+};
+
 /* The rest is the state of the driver. Counters of rings are free running. */
 
 /* Something that a command has created in the card */
 struct mlx5_obj {
 	struct mlx5_obj __arena *prev;
 	u32 id;
+	u32 table_id;		/* of a flow group */
 	u16 destroy_opcode;
 	bool exists;
 };
@@ -417,6 +498,7 @@ struct mlx5_dev {
 		u32 gen[MLX5_ST_SZ_DW(cmd_hca_cap)];
 		u32 gen_max[MLX5_ST_SZ_DW(cmd_hca_cap)];
 		u32 eth[MLX5_ST_SZ_DW(cmd_hca_cap)];
+		u32 flow_table[MLX5_ST_SZ_DW(cmd_hca_cap)];
 	} caps;
 
 	struct mlx5_obj __arena *last_obj;
@@ -424,6 +506,7 @@ struct mlx5_dev {
 	struct mlx5_obj uar;
 	struct mlx5_eq pages_eq;	/* polled, never armed */
 
+	struct mlx5_eq async_eq;	/* from open() to close() */
 	struct mlx5_obj pd;
 	struct mlx5_obj td;
 	struct mlx5_obj mkey;
@@ -432,9 +515,30 @@ struct mlx5_dev {
 	u32 out_of_buffer;
 	u32 inline_mode;
 	u32 min_inline;
+	bool queue_error;
+	bool up;
 	u32 num_channels;
 	struct mlx5_channel channels[BPF_NIC_MAX_QUEUES];
 
+	struct mlx5_obj rqt;
+	struct mlx5_obj tirs[MLX5_NUM_TT];
+	u32 rss_key[MLX5_RSS_KEY_SIZE / sizeof(u32)];
+
+	struct mlx5_obj anchor_ft;
+	struct mlx5_obj l2_ft;
+	struct mlx5_obj ttc_ft;
+	struct mlx5_obj groups[MLX5_NUM_FG];
+	u32 num_ttc_rules;
+	u64 addrs[MLX5_MAX_ADDRS];	/* by entry of l2_ft, 0 if free */
+	u64 new_addrs[MLX5_MAX_ADDRS];
+	bool allmulti;
+	bool promisc;
+
+	u64 perm_addr;
+	u32 max_mtu;
+	u32 mtu;
+	bool link_changed;
+
 	/* pages_cmd can run while cmd does, see mlx5_cmd_run() */
 	struct mlx5_cmd cmd;
 	struct mlx5_cmd pages_cmd;
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_nic.c b/tools/testing/selftests/bpf/prog_tests/bpf_nic.c
index 1e6d6414fbeb..c7618f463395 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_nic.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_nic.c
@@ -91,6 +91,8 @@ void test_bpf_nic(void)
 
 	if (test__start_subtest("igb"))
 		load_driver("bpf_nic_igb.bpf.o");
+	if (test__start_subtest("mlx5"))
+		load_driver("bpf_nic_mlx5.bpf.o");
 
 	for (i = 0; i < ARRAY_SIZE(refusals); i++)
 		if (test__start_subtest(refusals[i].map))
diff --git a/tools/testing/selftests/bpf/progs/bpf_nic_mlx5.c b/tools/testing/selftests/bpf/progs/bpf_nic_mlx5.c
new file mode 100644
index 000000000000..743057c675f2
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/bpf_nic_mlx5.c
@@ -0,0 +1,5 @@
+// SPDX-License-Identifier: GPL-2.0
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+	defined(__BPF_FEATURE_LOAD_ACQ_STORE_REL)
+#include "bpf_nic/progs/mlx5.bpf.c"
+#endif
