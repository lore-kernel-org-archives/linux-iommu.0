Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677175;
	b=EoO0GJAkm5QuUaxc+HxkgFR8j4H9E8Y0OyZrKZUxr436Igd3sLOqVv5pbsBHfI/VXD5+
	 6ytvXbztJ2xgDD9YfV6ognBabK58MDN71dtSjkR2Is1Tbh8jZrq86zZ2zkjzndokR+HSf
	 xWrejr15fnm9NwGEYzBGUu3Whcdr19a5IF+5NYg7IAp1szHtnS9+mfBv+Q9KWFGkRUau1
	 W1CfoqNP7+o12mnMY0TVj0e9q9mKmu5HnZARChO0pVscKBZoH+llQqcLF43CAliQaQC0k
	 w8eVJZBvWwm0v+u/e7ReM52hOB2p7bdtxlyRSSxXxiR+SU893qsb2UElEVJV0dUVTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w6sQ0+b6PZLBmfDCYRGUDf1oadMeJzeNQx+4dagX9EQ=;
	b=1Jpdoaqym6UCA1RHeb9hKFPz+224F28vtw1DLqoxI7mv5EUsWxCVJ7id8dLSY80RzNgv
	 jiFcxEW2L3Fz5d+Cvx9WFBbtfZTvEy79EPoQrTmZqYcc/06y/j/zgdRbYa8KCDbB6XthS
	 UbPIUh1S5a7fAOEH/kNRCgEyQC+VcjZ8F4BBvYwJLMGvKILrKuUjYpuE8E9XAt7/gDM2R
	 3eLw9AN/FgcnKN2IjR82JmFanQgY7qxM+emQpkRdxPFTIqUQBEck+qpcHrOmqQ2GrhVAk
	 6jAoDn+Ab2Kt1msl2NUDeE5RVqxwO0O/2POtIJNje2xMiUIdeEHThOKdP3wMXyVBxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3kZvUFY;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D731606A31C
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 20:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D731606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3kZvUFY
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so102383a91.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 12:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677173; x=1797281973; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6sQ0+b6PZLBmfDCYRGUDf1oadMeJzeNQx+4dagX9EQ=;
        b=f3kZvUFYcvYl0EZK0BJrZcLoWpemRXqZEZXAR+x+RI/GmpB1FpZ7QlkPBhY0Nuly+A
         xnTWkQYgqaaKd5mzwCuzPNDiKLc+40J5yjfJnR/fFLd5Zwx/UJ8tJwVzY4TENlwu+opD
         N8LCQl675fpsMIWgbJ3uXiagO1AvVzarGtB7DCu54+3zU0bo/fZPBcImx0iacx/eKCgW
         pnCzd0O6dwb0U7ColNUbmvhHmdcYSMmJ5BwRkSFeAhMV2qJGv9KTwk6QavlSn8CWk7nQ
         wgYVc1g+MuvOZQUfOTBEE3x44uqRteFLbhtYcW3aGHbYz7HA/4EAOggxQflD3P1QtYqv
         UtfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677173; x=1797281973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6sQ0+b6PZLBmfDCYRGUDf1oadMeJzeNQx+4dagX9EQ=;
        b=VAuaq5JFin+MGAqr37Cx/dCl+ldjqWffya7qekRyOhZ8ULr90CiMp9ivD3+Yknm2jk
         +d/awpOjQ7rTUTiAxSgwumXyD1iHqKyv7yP1n+nrxp/8bkM2IsP6oju8BE9xny1jmprv
         ukhRUEtF6p0lHtr7vjo/zsHW8y0JNPtBsKNjAYMKk80ho4wYsZgdsyY+Wqg2cMSnrdot
         K14dxTW41UI0+k/xov1YmMWDlHdW0eFQ8FESiFOG9QMg7cQDmsGPoyQQjoHXwUPPdvAF
         T7vqU42g2izx036SrJ3y7/bMr1xMua3+3IEIucOHIi+yuc9f78M5wSrooC5/luM86VQF
         5S7A==
X-Forwarded-Encrypted: i=1; AL+hErGaV/UJ1QTQZ2pTlUHeHXp0c2Gdg3DSAfuv4Tdd2Pk4ARgGkFzoDE2Ax0vIMbCRUgb06LEDfQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHoslG4yBbomLra8HChWr7qPLsrmHdd/zRqdq07gIjsYqtDWogu
	xsSCyQnwH/E3nwoH1/uuaRt+GDy0yLvtOzV/bCQ4ZQZcTG7soyZJ0q7x
X-Gm-Gg: AZFdTZd5VYjSVTbfuPuDDzT1mFeuWTFvUGJP/mopG51kIKxbl+HYE9gDOfZMqgmAqnH
	f2YktXsBAqZjoDjsAr24zk4qIkD/ogHn3pKkcE3Bq6dPHUyQb3FCjKQOEAgj3L+iNLpo0o025Co
	e2GCM0z93xdtB+u6eE6+WEnbrcwB+RwvRd9kzkgrmNioif01rT+JLlWP1TdFKH9/0dtJIgdOnfx
	l/QrBhDoTv4hF/JhgSIgQ9S2yZOLKJGXoNlRYHIXJK/eEzG99qLPXOCPtdv0Mv3JvqgBuSN1qOG
	v9z5qNrlpwHHzPB2k6FxKS7bdUd5vA9MPM1cZ7lzx8V1xmbEAWIWlJ8gYBTXxn1L3IZpKVoba1c
	cyBtDoZCr1lGWArwjwFakxCgwADC9TDZizheJZJfaz5um9BEumvT6DMAMm0v/MsPoSU3+2/rSeJ
	s3s+wY0hykoFuSz3iuQgbDnGjyEk9/OF/JNgjzj+ZA7F4TAts9uNaiITvGl64Z1kfCuI0hrQ9xC
	+wvqgOrVRPw47CEw5V9ofwpXKKL+7FR0jMSw1+dgs1L3GvZ6DF9MIhnr+ZxCMEAMhJaYXpfrRw0
	P42ipS4OrBjSKcx2RcVKaibpMQNZ9gfcTcFGfvfENYVYwRS6vLRMwprMfpIwy1u8vHebwCi8w6Y
	8ErJUXCt2eMhujE93mhm6U0XSilz2cWKgOZJvkb3e9MUEPqq+qjZGq1cLRemmr9sUPqSXkxo+tP
	s=
X-Received: by 2002:a17:90a:da8e:b0:3ac:8af9:4a6a with SMTP id 98e67ed59e1d1-3b5e06bf3d5mr9936816a91.42.1796677173118;
        Mon, 07 Dec 2026 12:59:33 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm108603a91.0.2026.12.07.12.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:32 -0800 (PST)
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
Subject: [PATCH bpf-next 03/12] net: bpf_nic: Add the netdev and the data path
Date: Mon,  7 Dec 2026 20:58:49 +0000
Message-ID: <20261207205900.4033348-4-alexei.starovoitov@gmail.com>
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

The kernel owns the netdev, NAPI and all skbs. It calls the driver for
what depends on the card, and does not trust the result:

  driver reports             kernel
  --------------             ------
  length of a frame          drops the frame if it is too long for the MTU
  number of frames sent      completes no more than are in flight
  error from an op           turns the carrier off, asks for a reset

Send:

  ndo_start_xmit()
    -> xmit()                driver finds room in the arena
         bpf_nic_tx_copy()   skb is copied there
    -> tx_flush()            driver rings the doorbell

Receive:

  NAPI
    -> poll()                driver reads its rx ring
         bpf_nic_rx()        frame is copied into an skb, or lent
    -> napi_gro_*()          after poll() has returned

A lent frame is not copied, except for its headers:

     skb head                        arena
  +-------------+            +---------+--------------------+
  |   headers   | <-- copy --| headers |      payload       |
  +-------------+            +---------+--------------------+
  |   frags     | -----------------------^
  +-------------+   each frag holds a reference to its page

The driver and the card can write to the arena at any time. So the kernel
does not use build_skb(). A bug can change payload that waits in a socket,
but not skb_shared_info, and not the headers that the stack has pulled.
The skb has SKBFL_SHARED_FRAG, as after vmsplice(), so that ESP does not
decrypt in place.

Why not page_pool: a pool trusts the driver to give back each page exactly
once. Here the driver holds no reference that a bug can leak or drop
twice. It maps its buffers once, posts them itself, and asks
bpf_nic_rx_busy() whether the stack is done. That tests page_ref_count(),
as ixgbe and i40e do. A stray reference only makes a buffer look busy. The
references keep the pages when the arena is gone, so nothing has to wait
for a socket.

truesize of a lent frame counts its bytes, not the pages that it pins. The
driver allocates its rx buffers once, and copies when none is free. So slow
readers can pin only these buffers, one set for each start of the driver.

TCP drops data within its window if the truesize of lent and copied frames
differs much. So if GRO holds any skb, add the overhead of a copy to the
truesize of a lent frame. That is not enough for jumbo frames with 4K
pages, since their copies are rounded up to 16K.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 Documentation/networking/bpf_nic.rst |   2 +
 drivers/net/bpf_nic/Makefile         |   1 +
 drivers/net/bpf_nic/netdev.c         | 352 +++++++++++++++++++
 drivers/net/bpf_nic/nic.h            |  68 ++++
 drivers/net/bpf_nic/txrx.c           | 483 +++++++++++++++++++++++++++
 5 files changed, 906 insertions(+)
 create mode 100644 drivers/net/bpf_nic/netdev.c
 create mode 100644 drivers/net/bpf_nic/txrx.c

diff --git a/Documentation/networking/bpf_nic.rst b/Documentation/networking/bpf_nic.rst
index d85710c87410..076d442767bc 100644
--- a/Documentation/networking/bpf_nic.rst
+++ b/Documentation/networking/bpf_nic.rst
@@ -235,3 +235,5 @@ Reference
 
 .. kernel-doc:: drivers/net/bpf_nic/ops.h
 .. kernel-doc:: drivers/net/bpf_nic/dma.c
+.. kernel-doc:: drivers/net/bpf_nic/netdev.c
+.. kernel-doc:: drivers/net/bpf_nic/txrx.c
diff --git a/drivers/net/bpf_nic/Makefile b/drivers/net/bpf_nic/Makefile
index d43afc267459..5751ef7d6cf3 100644
--- a/drivers/net/bpf_nic/Makefile
+++ b/drivers/net/bpf_nic/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_BPF_NIC) += bpf_nic.o
 bpf_nic-y := dma.o
+bpf_nic-y += netdev.o txrx.o
diff --git a/drivers/net/bpf_nic/netdev.c b/drivers/net/bpf_nic/netdev.c
new file mode 100644
index 000000000000..c40888d3e05f
--- /dev/null
+++ b/drivers/net/bpf_nic/netdev.c
@@ -0,0 +1,352 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The netdev. This file starts and halts the driver and calls the ops that can
+ * sleep. The data path in txrx.c calls the other ops.
+ */
+#include <linux/ethtool.h>
+
+#include "nic.h"
+
+/*
+ * The time limits of ops that sleep. probe() gets the most, since firmware can
+ * take a minute to boot. The other ops may run under RTNL, so they get less.
+ *
+ * A restart calls close(), remove(), probe(), open() and configure(). The sum
+ * of their limits is below the 120 seconds of the hung task detector.
+ */
+#define BPF_NIC_PROBE_TIMEOUT	(70 * HZ)
+#define BPF_NIC_OP_TIMEOUT	(10 * HZ)
+
+#define BPF_NIC_FEATURES	(NETIF_F_SG | NETIF_F_IP_CSUM | \
+				 NETIF_F_IPV6_CSUM | NETIF_F_TSO | \
+				 NETIF_F_TSO6 | NETIF_F_RXCSUM | NETIF_F_RXHASH)
+
+/*
+ * Check the result of an op. If it is not 0, log it and ask for a reset. A
+ * buggy driver can return any number, so callers get only 0 or -EIO.
+ */
+int bpf_nic_result(struct bpf_nic *nic, const char *op, int ret)
+{
+	if (likely(!ret))
+		return 0;
+
+	dev_err_ratelimited(&nic->pdev->dev, "%s failed: %d\n", op, ret);
+	WRITE_ONCE(nic->failed, true);
+	netif_carrier_off(nic->dev);
+	return -EIO;
+}
+
+static int bpf_nic_configure(struct bpf_nic *nic, const u8 *addr, u32 mtu)
+{
+	struct bpf_nic_config *cfg = &nic->config;
+	struct net_device *dev = nic->dev;
+	struct netdev_hw_addr *ha;
+
+	if (!nic->opened)
+		return 0;
+
+	cfg->addr = ether_addr_to_u64(addr);
+	cfg->mtu = mtu;
+	cfg->promisc = dev->flags & IFF_PROMISC;
+	cfg->allmulti = dev->flags & IFF_ALLMULTI;
+	cfg->mc_count = 0;
+
+	netif_addr_lock_bh(dev);
+	netdev_for_each_mc_addr(ha, dev) {
+		if (cfg->mc_count < BPF_NIC_MAX_MC)
+			cfg->mc[cfg->mc_count++] = ether_addr_to_u64(ha->addr);
+		else
+			cfg->allmulti = true;
+	}
+	netif_addr_unlock_bh(dev);
+
+	nic->deadline = jiffies + BPF_NIC_OP_TIMEOUT;
+	return bpf_nic_result(nic, "configure", nic->ops->configure(nic, cfg));
+}
+
+static int bpf_nic_close(struct net_device *dev)
+{
+	struct bpf_nic *nic = netdev_priv(dev);
+	u32 i;
+
+	if (!nic->opened)
+		return 0;
+	nic->opened = false;
+
+	netif_carrier_off(dev);
+	for (i = 0; i < nic->nr_queues; i++)
+		napi_disable_locked(&nic->queues[i].napi);
+	netif_tx_disable(dev);
+	/* Wait for irq_enable(), which runs after NAPI is complete */
+	synchronize_net();
+	for (i = 0; i < nic->nr_queues; i++)
+		bpf_nic_tx_purge(&nic->queues[i]);
+
+	nic->deadline = jiffies + BPF_NIC_OP_TIMEOUT;
+	bpf_nic_result(nic, "close", nic->ops->close(nic));
+	return 0;
+}
+
+static int bpf_nic_open(struct net_device *dev)
+{
+	struct bpf_nic *nic = netdev_priv(dev);
+	int err;
+	u32 i;
+
+	if (READ_ONCE(nic->failed))
+		return -EIO;
+
+	nic->deadline = jiffies + BPF_NIC_OP_TIMEOUT;
+	err = bpf_nic_result(nic, "open", nic->ops->open(nic));
+	if (err)
+		return err;
+	nic->opened = true;
+
+	for (i = 0; i < nic->nr_queues; i++) {
+		napi_enable_locked(&nic->queues[i].napi);
+		/* Run NAPI, which calls irq_enable() when it is complete */
+		local_bh_disable();
+		napi_schedule(&nic->queues[i].napi);
+		local_bh_enable();
+	}
+
+	err = bpf_nic_configure(nic, dev->dev_addr, dev->mtu);
+	if (err) {
+		bpf_nic_close(dev);
+		return err;
+	}
+	netif_tx_wake_all_queues(dev);
+	/* service() reports the link */
+	mod_delayed_work(system_dfl_long_wq, &nic->work, 0);
+	return 0;
+}
+
+static int bpf_nic_set_rx_mode(struct net_device *dev,
+			       struct netdev_hw_addr_list *uc,
+			       struct netdev_hw_addr_list *mc)
+{
+	return bpf_nic_configure(netdev_priv(dev), dev->dev_addr, dev->mtu);
+}
+
+static int bpf_nic_set_mac_address(struct net_device *dev, void *p)
+{
+	struct sockaddr *addr = p;
+	int err;
+
+	err = eth_prepare_mac_addr_change(dev, addr);
+	if (err)
+		return err;
+	err = bpf_nic_configure(netdev_priv(dev), addr->sa_data, dev->mtu);
+	if (err)
+		return err;
+	eth_commit_mac_addr_change(dev, addr);
+	return 0;
+}
+
+static int bpf_nic_change_mtu(struct net_device *dev, int mtu)
+{
+	int err;
+
+	err = bpf_nic_configure(netdev_priv(dev), dev->dev_addr, mtu);
+	if (err)
+		return err;
+	WRITE_ONCE(dev->mtu, mtu);
+	return 0;
+}
+
+static void bpf_nic_tx_timeout(struct net_device *dev, unsigned int queue)
+{
+	bpf_nic_result(netdev_priv(dev), "xmit", -ETIMEDOUT);
+}
+
+static const struct net_device_ops bpf_nic_netdev_ops = {
+	.ndo_open		= bpf_nic_open,
+	.ndo_stop		= bpf_nic_close,
+	.ndo_start_xmit		= bpf_nic_xmit,
+	.ndo_tx_timeout		= bpf_nic_tx_timeout,
+	.ndo_features_check	= bpf_nic_features_check,
+	.ndo_set_rx_mode_async	= bpf_nic_set_rx_mode,
+	.ndo_set_mac_address	= bpf_nic_set_mac_address,
+	.ndo_change_mtu		= bpf_nic_change_mtu,
+};
+
+static int bpf_nic_get_link_ksettings(struct net_device *dev,
+				      struct ethtool_link_ksettings *cmd)
+{
+	struct bpf_nic *nic = netdev_priv(dev);
+	bool known;
+
+	known = netif_carrier_ok(dev) && nic->speed;
+	cmd->base.speed = known ? nic->speed : SPEED_UNKNOWN;
+	cmd->base.duplex = known ? DUPLEX_FULL : DUPLEX_UNKNOWN;
+	cmd->base.port = PORT_OTHER;
+	return 0;
+}
+
+static const struct ethtool_ops bpf_nic_ethtool_ops = {
+	.op_needs_rtnl		= ETHTOOL_OP_NEEDS_RTNL_GLINK,
+	.get_link		= ethtool_op_get_link,
+	.get_link_ksettings	= bpf_nic_get_link_ksettings,
+	.get_ts_info		= ethtool_op_get_ts_info,
+};
+
+/* Start the driver on a device that was just reset */
+void bpf_nic_start(struct bpf_nic *nic)
+{
+	struct net_device *dev = nic->dev;
+	struct bpf_nic_hw hw = {
+		.dma_base = nic->iova.addr,
+		.max_queues = dev->real_num_tx_queues,
+		.node = dev_to_node(&nic->pdev->dev),
+		.vendor = nic->pdev->vendor,
+		.device = nic->pdev->device,
+	};
+
+	/*
+	 * probe() can take a minute, and tasks that hold RTNL can wait for the
+	 * instance lock. So probe() runs without this lock. @failed is true
+	 * here and keeps the other ops out.
+	 */
+	nic->probed = true;
+	nic->deadline = jiffies + BPF_NIC_PROBE_TIMEOUT;
+	if (bpf_nic_result(nic, "probe", nic->ops->probe(nic, &hw)) ||
+	    !nic->nr_queues)
+		return;
+
+	netdev_lock(dev);
+	WRITE_ONCE(nic->failed, false);
+	if (netif_running(dev))
+		bpf_nic_open(dev);
+	netdev_unlock(dev);
+}
+
+void bpf_nic_service(struct bpf_nic *nic)
+{
+	netdev_lock(nic->dev);
+	if (!READ_ONCE(nic->failed)) {
+		nic->deadline = jiffies + BPF_NIC_OP_TIMEOUT;
+		bpf_nic_result(nic, "service", nic->ops->service(nic));
+	}
+	netdev_unlock(nic->dev);
+}
+
+/* After this no op runs until bpf_nic_start() */
+void bpf_nic_halt(struct bpf_nic *nic)
+{
+	/*
+	 * Set this before taking the lock. The task that has the lock may wait
+	 * for the data path, and @failed stops a data path that is never idle.
+	 */
+	WRITE_ONCE(nic->failed, true);
+	netdev_lock(nic->dev);
+	bpf_nic_close(nic->dev);
+	netdev_unlock(nic->dev);
+
+	if (!nic->probed)
+		return;
+	nic->probed = false;
+	nic->deadline = jiffies + BPF_NIC_OP_TIMEOUT;
+	bpf_nic_result(nic, "remove", nic->ops->remove(nic));
+}
+
+struct bpf_nic *bpf_nic_alloc(struct pci_dev *pdev, u32 max_queues)
+{
+	struct bpf_nic_queue *q;
+	struct net_device *dev;
+	struct bpf_nic *nic;
+	u32 i;
+
+	dev = alloc_etherdev_mq(struct_size(nic, queues, max_queues),
+				max_queues);
+	if (!dev)
+		return NULL;
+
+	SET_NETDEV_DEV(dev, &pdev->dev);
+	dev->netdev_ops = &bpf_nic_netdev_ops;
+	dev->ethtool_ops = &bpf_nic_ethtool_ops;
+	dev->request_ops_lock = true;
+	dev->pcpu_stat_type = NETDEV_PCPU_STAT_DSTATS;
+	dev->priv_flags |= IFF_LIVE_ADDR_CHANGE | IFF_DISABLE_NETPOLL;
+	dev->hw_features = BPF_NIC_FEATURES;
+	dev->features = BPF_NIC_FEATURES | NETIF_F_HIGHDMA;
+	dev->vlan_features = dev->features;
+	netif_set_affinity_auto(dev);
+	netif_carrier_off(dev);
+
+	nic = netdev_priv(dev);
+	nic->dev = dev;
+	nic->pdev = pdev;
+	nic->failed = true;
+	xa_init(&nic->dma_pages);
+
+	for (i = 0; i < max_queues; i++) {
+		q = &nic->queues[i];
+		q->nic = nic;
+		q->index = i;
+		netif_napi_add_config(dev, &q->napi, bpf_nic_napi_poll, i);
+		netif_napi_set_irq(&q->napi, pci_irq_vector(pdev, i + 1));
+	}
+	return nic;
+}
+
+__bpf_kfunc_start_defs();
+
+/**
+ * bpf_nic_set_info - describe the device, from probe()
+ * @nic: the device
+ * @addr: its permanent address. The kernel replaces one that is not valid.
+ * @queues: the pairs of queues that the driver runs
+ * @max_mtu: the largest MTU
+ *
+ * The netdev outlives a restart and an update of the driver. It keeps the
+ * values of the first call, and each later call must pass the same @queues.
+ *
+ * Return: 0, or -EINVAL if the numbers do not fit the netdev.
+ */
+__bpf_kfunc int bpf_nic_set_info(struct bpf_nic *nic, u64 addr, u32 queues,
+				 u32 max_mtu)
+{
+	struct net_device *dev = nic->dev;
+	u8 mac[ETH_ALEN] __aligned(2);
+
+	if (nic->nr_queues)
+		return queues == nic->nr_queues ? 0 : -EINVAL;
+	if (!queues || queues > dev->num_tx_queues || max_mtu < ETH_DATA_LEN)
+		return -EINVAL;
+
+	nic->nr_queues = queues;
+	dev->max_mtu = min(max_mtu, BPF_NIC_MAX_MTU);
+	u64_to_ether_addr(addr, mac);
+	if (is_valid_ether_addr(mac))
+		eth_hw_addr_set(dev, mac);
+	else
+		eth_hw_addr_random(dev);
+	return 0;
+}
+
+/**
+ * bpf_nic_set_link - report the state of the link, from service()
+ * @nic: the device
+ * @up: there is a carrier
+ * @speed: in Mb/s, 0 if it is not known
+ */
+__bpf_kfunc void bpf_nic_set_link(struct bpf_nic *nic, bool up, u32 speed)
+{
+	nic->speed = speed <= SPEED_1600000 ? speed : 0;
+	if (up && !READ_ONCE(nic->failed) && nic->opened)
+		netif_carrier_on(nic->dev);
+	else
+		netif_carrier_off(nic->dev);
+}
+
+/**
+ * bpf_nic_rx_missed - count frames that the device has dropped for lack of room
+ * @nic: the device
+ * @frames: how many since the last call
+ */
+__bpf_kfunc void bpf_nic_rx_missed(struct bpf_nic *nic, u32 frames)
+{
+	DEV_STATS_ADD(nic->dev, rx_missed_errors, frames);
+}
+
+__bpf_kfunc_end_defs();
diff --git a/drivers/net/bpf_nic/nic.h b/drivers/net/bpf_nic/nic.h
index ff1362f41aca..ed1c4cb081b2 100644
--- a/drivers/net/bpf_nic/nic.h
+++ b/drivers/net/bpf_nic/nic.h
@@ -6,22 +6,75 @@
 #include <linux/bpf.h>
 #include <linux/btf.h>
 #include <linux/dma-mapping.h>
+#include <linux/etherdevice.h>
 #include <linux/pci.h>
 #include <linux/xarray.h>
 
 #include "ops.h"
 
+/*
+ * A received frame that poll() has reported. The kernel drops it if it has
+ * neither @skb nor @page.
+ */
+struct bpf_nic_frame {
+	struct sk_buff *skb;		/* the copy, if it was copied */
+	struct page *page;		/* the first page, if it is lent */
+	void *data;
+	u32 len;
+	u32 hash;
+	u32 flags;
+};
+
+/* A pair of rx and tx queues */
+struct bpf_nic_queue {
+	struct napi_struct napi;
+	struct bpf_nic *nic;
+	u32 index;
+	u32 busy_rounds;
+	u32 rx_headlen;			/* headers of the last lent frame */
+	u32 rx_pages;			/* that bpf_nic_rx_busy() can check */
+
+	/* What the current poll() has reported */
+	u32 rx_count;
+	u32 tx_done;
+	struct bpf_nic_frame rx_frames[NAPI_POLL_WEIGHT];
+
+	/* Frames in flight, under the lock of the tx queue */
+	u32 tx_head ____cacheline_aligned;
+	u32 tx_tail;
+	u32 tx_bytes;
+	struct sk_buff *tx_skbs[BPF_NIC_TX_FRAMES];
+};
+
 /*
  * A PCI function with a driver attached, netdev_priv(). Lock order: the device
  * lock, RTNL, the instance lock of the netdev.
  */
 struct bpf_nic {
+	struct net_device *dev;
 	struct pci_dev *pdev;
 
+	/* Under the device lock. @ops changes while the driver is halted */
+	const struct bpf_nic_ops *ops;
+	bool probed;
+
+	/* The device needs a reset. Any context can set this */
+	bool failed;
+	struct delayed_work work;
+
+	/* Under the instance lock */
+	bool opened;
+	u32 speed;
+	struct bpf_nic_config config;
+
 	/* For the ops that can sleep. One of them runs at a time */
+	unsigned long deadline;
 	struct dma_iova_state iova;
 	void *arena;			/* NAPI reads this and @dma_pages */
 	struct xarray dma_pages;
+
+	u32 nr_queues;
+	struct bpf_nic_queue queues[];
 };
 
 /* dma.c */
@@ -30,4 +83,19 @@ long bpf_nic_arena_offset(struct bpf_prog_aux *aux, void *mem, u32 len);
 struct page *bpf_nic_dma_page(struct bpf_nic *nic, void *mem);
 void bpf_nic_dma_unmap_all(struct bpf_nic *nic);
 
+/* netdev.c */
+struct bpf_nic *bpf_nic_alloc(struct pci_dev *pdev, u32 max_queues);
+int bpf_nic_result(struct bpf_nic *nic, const char *op, int ret);
+void bpf_nic_start(struct bpf_nic *nic);
+void bpf_nic_service(struct bpf_nic *nic);
+void bpf_nic_halt(struct bpf_nic *nic);
+
+/* txrx.c */
+netdev_features_t bpf_nic_features_check(struct sk_buff *skb,
+					 struct net_device *dev,
+					 netdev_features_t features);
+netdev_tx_t bpf_nic_xmit(struct sk_buff *skb, struct net_device *dev);
+int bpf_nic_napi_poll(struct napi_struct *napi, int budget);
+void bpf_nic_tx_purge(struct bpf_nic_queue *q);
+
 #endif /* _BPF_NIC_H */
diff --git a/drivers/net/bpf_nic/txrx.c b/drivers/net/bpf_nic/txrx.c
new file mode 100644
index 000000000000..da9ea08f1059
--- /dev/null
+++ b/drivers/net/bpf_nic/txrx.c
@@ -0,0 +1,483 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The data path. Send a frame:
+ *
+ *   kernel (C)                  driver (BPF)                 card
+ *
+ *   bpf_nic_xmit()
+ *     check, keep the skb
+ *     ops->xmit() ------------> choose a buffer in the arena
+ *     copy the skb <----------- bpf_nic_tx_copy()
+ *                               write descriptors
+ *     ops->tx_flush() --------> write the doorbell --------> read by DMA, send
+ *                                                            write completion
+ *   NAPI <-------------------------------------------------- MSI-X interrupt
+ *     ops->poll() ------------> read the completion
+ *     count frames <----------- bpf_nic_tx_done()
+ *     free the skbs
+ *
+ * Receive a frame:
+ *                                                            write by DMA
+ *   NAPI <-------------------------------------------------- MSI-X interrupt
+ *     ops->poll() ------------> read the completion
+ *     lend or copy <----------- bpf_nic_rx()
+ *                               post a buffer -------------> use it for DMA
+ *     bpf_nic_receive(), GRO
+ *
+ * One ops->poll() does both. After NAPI is complete, ops->irq_enable() runs.
+ *
+ * A buggy driver or its device can write to the arena at any time. The stack
+ * trusts skb_shared_info and the headers that it has pulled, so these are never
+ * in the arena. Only the frags of a lent frame point there.
+ */
+#include <linux/if_vlan.h>
+#include <net/tcp.h>
+
+#include "nic.h"
+
+#define BPF_NIC_BUSY_ROUNDS	1024
+#define BPF_NIC_POLL_PAGES	1024
+#define BPF_NIC_RX_HEAD		128
+
+static u32 bpf_nic_max_frame(const struct net_device *dev)
+{
+	return ETH_HLEN + 2 * VLAN_HLEN + READ_ONCE(dev->mtu);
+}
+
+/* Returns the protocol if the IP header spans @l3 to @l4 and is sound, or 0 */
+static u8 bpf_nic_l4_proto(const struct sk_buff *skb, int l3, int l4)
+{
+	const struct ipv6hdr *ip6 = (void *)skb->data + l3;
+	const struct iphdr *ip = (void *)skb->data + l3;
+	__be16 type = *(__be16 *)(skb->data + l3 - ETH_TLEN);
+
+	if (type == htons(ETH_P_IP) && ip->version == 4 &&
+	    l4 - l3 == ip->ihl * 4 && !ip_is_fragment(ip) &&
+	    l3 + ntohs(ip->tot_len) == skb->len)
+		return ip->protocol;
+	if (type == htons(ETH_P_IPV6) && ip6->version == 6 &&
+	    l4 - l3 == sizeof(*ip6) && l4 + ntohs(ip6->payload_len) == skb->len)
+		return ip6->nexthdr;
+	return 0;
+}
+
+/*
+ * Fill in the offloads of @tx. Returns false if the device cannot do them.
+ *
+ * A device parses the headers itself, and may stop the queue if they do not
+ * match the descriptor. A sender of bad headers must not cause a reset.
+ */
+static bool bpf_nic_tx_offload(const struct sk_buff *skb, struct bpf_nic_tx *tx)
+{
+	int l3 = ETH_HLEN, l4 = skb_checksum_start_offset(skb);
+	u32 mss = skb_shinfo(skb)->gso_size, hdr_len = 0;
+	const struct tcphdr *th = (void *)skb->data + l4;
+
+	if (skb->ip_summed != CHECKSUM_PARTIAL || l4 < l3 ||
+	    l4 + skb->csum_offset + sizeof(__sum16) > skb_headlen(skb))
+		return false;
+	if (eth_type_vlan(skb_eth_hdr(skb)->h_proto))
+		l3 += VLAN_HLEN;
+	if (l4 < l3 + sizeof(struct iphdr))
+		return false;
+
+	switch (bpf_nic_l4_proto(skb, l3, l4)) {
+	case IPPROTO_UDP:
+		if (skb->csum_offset != offsetof(struct udphdr, check) || mss)
+			return false;
+		break;
+	case IPPROTO_TCP:
+		if (skb->csum_offset != offsetof(struct tcphdr, check))
+			return false;
+		hdr_len = l4 + __tcp_hdrlen(th);
+		if (hdr_len < l4 + sizeof(*th) || hdr_len + mss > skb->len)
+			return false;
+		break;
+	default:
+		return false;
+	}
+
+	if (mss) {
+		if (mss < TCP_MIN_MSS ||
+		    hdr_len - l3 + mss > READ_ONCE(skb->dev->mtu))
+			return false;
+		tx->hdr_len = hdr_len;
+		tx->mss = mss;
+	}
+	tx->l3_offset = l3;
+	tx->l4_offset = l4;
+	tx->csum_offset = skb->csum_offset;
+	return true;
+}
+
+netdev_features_t bpf_nic_features_check(struct sk_buff *skb,
+					 struct net_device *dev,
+					 netdev_features_t features)
+{
+	struct bpf_nic_tx tx;
+
+	if (skb_is_gso(skb) && !bpf_nic_tx_offload(skb, &tx))
+		features &= ~NETIF_F_GSO_MASK;
+	return vlan_features_check(skb, features);
+}
+
+/* Returns false if the frame cannot be sent */
+static bool bpf_nic_tx_prepare(struct sk_buff *skb, struct bpf_nic_tx *tx)
+{
+	if (skb_is_gso(skb))
+		return bpf_nic_tx_offload(skb, tx);
+	if (skb->len > bpf_nic_max_frame(skb->dev))
+		return false;
+	if (skb->ip_summed == CHECKSUM_PARTIAL && !bpf_nic_tx_offload(skb, tx))
+		return !skb_checksum_help(skb);
+	return true;
+}
+
+static bool bpf_nic_tx_full(const struct bpf_nic_queue *q)
+{
+	return q->tx_head - q->tx_tail >= BPF_NIC_TX_FRAMES ||
+	       q->tx_bytes >= BPF_NIC_TX_BYTES;
+}
+
+netdev_tx_t bpf_nic_xmit(struct sk_buff *skb, struct net_device *dev)
+{
+	struct netdev_queue *txq = skb_get_tx_queue(dev, skb);
+	struct bpf_nic *nic = netdev_priv(dev);
+	struct bpf_nic_tx tx = {
+		.queue = skb_get_queue_mapping(skb),
+		.len = max(skb->len, ETH_ZLEN),
+		.skb = skb,
+	};
+	struct bpf_nic_queue *q;
+	bool flush = true;
+
+	/*
+	 * A full queue is stopped. Check again, because one more frame could
+	 * overwrite an entry of tx_skbs[].
+	 */
+	q = &nic->queues[tx.queue];
+	if (unlikely(READ_ONCE(nic->failed) || bpf_nic_tx_full(q) ||
+		     !bpf_nic_tx_prepare(skb, &tx))) {
+		dev_dstats_tx_dropped(dev);
+		dev_kfree_skb_any(skb);
+		goto out;
+	}
+
+	q->tx_skbs[q->tx_head++ % BPF_NIC_TX_FRAMES] = skb;
+	q->tx_bytes += skb->len;
+	if (bpf_nic_tx_full(q))
+		netif_tx_stop_queue(txq);
+	flush = __netdev_tx_sent_queue(txq, skb->len, netdev_xmit_more());
+
+	skb_tx_timestamp(skb);
+	bpf_nic_result(nic, "xmit", nic->ops->xmit(nic, &tx));
+out:
+	if (flush && !READ_ONCE(nic->failed))
+		bpf_nic_result(nic, "tx_flush",
+			       nic->ops->tx_flush(nic, tx.queue));
+	return NETDEV_TX_OK;
+}
+
+static void bpf_nic_tx_complete(struct bpf_nic_queue *q, int budget)
+{
+	struct net_device *dev = q->nic->dev;
+	struct netdev_queue *txq;
+	u32 i, frames, bytes = 0;
+	struct sk_buff *skb;
+
+	/*
+	 * A buggy driver can report a frame as sent while xmit() still copies
+	 * it. The lock makes sure that its skb is not freed before that ends.
+	 */
+	txq = netdev_get_tx_queue(dev, q->index);
+	__netif_tx_lock(txq, smp_processor_id());
+
+	frames = min(q->tx_done, q->tx_head - q->tx_tail);
+	for (i = 0; i < frames; i++) {
+		skb = q->tx_skbs[q->tx_tail++ % BPF_NIC_TX_FRAMES];
+		bytes += skb->len;
+		dev_dstats_tx_add(dev, skb->len);
+		napi_consume_skb(skb, budget);
+	}
+	q->tx_bytes -= bytes;
+	netdev_tx_completed_queue(txq, frames, bytes);
+	if (netif_tx_queue_stopped(txq) && !bpf_nic_tx_full(q))
+		netif_tx_wake_queue(txq);
+
+	__netif_tx_unlock(txq);
+}
+
+/* The queue and its NAPI are stopped */
+void bpf_nic_tx_purge(struct bpf_nic_queue *q)
+{
+	while (q->tx_tail != q->tx_head)
+		kfree_skb(q->tx_skbs[q->tx_tail++ % BPF_NIC_TX_FRAMES]);
+	q->tx_bytes = 0;
+	netdev_tx_reset_subqueue(q->nic->dev, q->index);
+}
+
+/*
+ * Make the skb of a lent frame. The headers are copied. The payload stays in
+ * the arena, and each frag holds a reference to its page:
+ *
+ *   skb      head             frags[0]          frags[1]
+ *              ^                 |                 |
+ *              | copy            v                 v
+ *   arena  [ headers | payload ........... ][ payload ... ]
+ *          |<------------ page ----------->||<-- next page -->|
+ */
+static struct sk_buff *bpf_nic_rx_frags(struct bpf_nic_queue *q,
+					const struct bpf_nic_frame *f)
+{
+	struct sk_buff *skb = napi_get_frags(&q->napi);
+	u32 i = 0, size, offset = offset_in_page(f->data);
+	struct page *page = f->page;
+
+	if (!skb) {
+		put_page(page);
+		return NULL;
+	}
+
+	memcpy(skb->data, page_address(page) + offset, BPF_NIC_RX_HEAD);
+
+	/*
+	 * Do not parse the headers of every frame. If GRO has merged the last
+	 * frame, this is its skb again, with its hash. The same hash means the
+	 * same flow, where the headers seldom change their length. If they get
+	 * longer, the stack pulls the rest.
+	 */
+	if (!f->hash || skb_get_hash_raw(skb) != f->hash)
+		q->rx_headlen = eth_get_headlen(skb->dev, skb->data,
+						BPF_NIC_RX_HEAD);
+
+	/* napi_reuse_skb() leaves these as they were */
+	skb_clear_hash(skb);
+	skb->csum_level = 0;
+
+	/* With payload in the head GRO would chain skbs, not merge frags */
+	__skb_put(skb, q->rx_headlen);
+
+	/* The driver can write to the frags, so do not decrypt in them */
+	skb_shinfo(skb)->flags |= SKBFL_SHARED_FRAG;
+
+	/*
+	 * The truesize of a frag is its size, not that of its page: a slow
+	 * reader makes the driver copy frames, not allocate pages.
+	 *
+	 * TCP derives its window from truesize, and the window must have room
+	 * for copies too. If GRO merges this skb, the truesize of its head is
+	 * lost. So if GRO holds any skb, add the overhead of a copy.
+	 */
+	if (q->napi.gro.bitmask)
+		skb->truesize += SKB_HEAD_ALIGN(NET_SKB_PAD + BPF_NIC_RX_HEAD);
+
+	for (offset += skb->len; ; offset = 0) {
+		size = min(f->len - skb->len, PAGE_SIZE - offset);
+		skb_add_rx_frag(skb, i++, page, offset, size, size);
+		if (skb->len == f->len)
+			return skb;
+
+		page = bpf_nic_dma_page(q->nic, f->data + skb->len);
+		if (!page) {
+			napi_free_frags(&q->napi);
+			return NULL;
+		}
+		get_page(page);
+	}
+}
+
+static void bpf_nic_receive(struct bpf_nic_queue *q,
+			    const struct bpf_nic_frame *f)
+{
+	struct sk_buff *skb = f->page ? bpf_nic_rx_frags(q, f) : f->skb;
+	struct net_device *dev = q->napi.dev;
+
+	if (!skb) {
+		dev_dstats_rx_dropped(dev);
+		return;
+	}
+
+	skb_record_rx_queue(skb, q->index);
+	if ((dev->features & NETIF_F_RXCSUM) && (f->flags & BPF_NIC_RX_CSUM_OK))
+		skb->ip_summed = CHECKSUM_UNNECESSARY;
+	if ((dev->features & NETIF_F_RXHASH) && f->hash)
+		skb_set_hash(skb, f->hash, f->flags & BPF_NIC_RX_HASH_L4 ?
+			     PKT_HASH_TYPE_L4 : PKT_HASH_TYPE_L3);
+
+	dev_dstats_rx_add(dev, f->len);
+	if (f->page) {
+		napi_gro_frags(&q->napi);
+	} else {
+		skb->protocol = eth_type_trans(skb, dev);
+		napi_gro_receive(&q->napi, skb);
+	}
+}
+
+int bpf_nic_napi_poll(struct napi_struct *napi, int budget)
+{
+	struct bpf_nic_queue *q = container_of(napi, typeof(*q), napi);
+	struct bpf_nic_poll poll = {
+		.queue = q->index,
+		.budget = min(budget, NAPI_POLL_WEIGHT),
+		.q = q,
+	};
+	struct bpf_nic *nic = q->nic;
+	int work;
+
+	q->rx_count = 0;
+	q->rx_pages = BPF_NIC_POLL_PAGES;
+	q->tx_done = 0;
+	if (likely(!READ_ONCE(nic->failed)))
+		bpf_nic_result(nic, "poll", nic->ops->poll(nic, &poll));
+
+	/* The stack runs after the driver has returned, not inside a kfunc */
+	if (q->tx_done)
+		bpf_nic_tx_complete(q, budget);
+	for (work = 0; work < q->rx_count; work++)
+		bpf_nic_receive(q, &q->rx_frames[work]);
+
+	if (work == poll.budget) {
+		/*
+		 * A driver may never run out of work. But CPU hotplug and the
+		 * stop of a NAPI thread wait until NAPI is complete. Complete
+		 * it from time to time, and at once if this CPU goes offline.
+		 */
+		if (++q->busy_rounds < BPF_NIC_BUSY_ROUNDS &&
+		    !cpu_dying(smp_processor_id()))
+			return budget;
+		work--;
+	}
+	q->busy_rounds = 0;
+
+	if (napi_complete_done(napi, work) && !READ_ONCE(nic->failed))
+		bpf_nic_result(nic, "irq_enable",
+			       nic->ops->irq_enable(nic, q->index));
+	return work;
+}
+
+/* Find the first page of a frame. The frame before it often has the same. */
+static struct page *bpf_nic_rx_page(struct bpf_nic_queue *q,
+				    const struct bpf_nic_frame *f)
+{
+	if (f != q->rx_frames && f[-1].page &&
+	    PFN_DOWN((long)f[-1].data) == PFN_DOWN((long)f->data))
+		return f[-1].page;
+	return bpf_nic_dma_page(q->nic, f->data);
+}
+
+__bpf_kfunc_start_defs();
+
+/**
+ * bpf_nic_tx_copy - copy the frame into the arena
+ * @tx: the argument of xmit()
+ * @buf__arena: room for @tx->len bytes
+ * @aux: implicit argument
+ *
+ * One xmit() can copy its frame once. A second call fails, because a copy that
+ * faults is slow, and an endless loop of copies would hold the CPU too long.
+ *
+ * Return: 0 or a negative errno.
+ */
+__bpf_kfunc int bpf_nic_tx_copy(struct bpf_nic_tx *tx, void *buf__arena,
+				struct bpf_prog_aux *aux)
+{
+	struct sk_buff *skb = tx->skb;
+
+	if (!skb || bpf_nic_arena_offset(aux, buf__arena, tx->len) < 0)
+		return -EFAULT;
+
+	tx->skb = NULL;
+	memset(buf__arena + skb->len, 0, tx->len - skb->len);
+	return skb_copy_bits(skb, 0, buf__arena, skb->len);
+}
+
+/**
+ * bpf_nic_tx_done - report that the device has sent frames
+ * @poll: the argument of poll()
+ * @frames: how many. They complete in the order of xmit().
+ */
+__bpf_kfunc void bpf_nic_tx_done(struct bpf_nic_poll *poll, u32 frames)
+{
+	poll->q->tx_done += frames;
+}
+
+/**
+ * bpf_nic_rx - pass a frame to the stack
+ * @poll: the argument of poll()
+ * @data__arena: the frame
+ * @len: its length without the FCS
+ * @hash: the RSS hash, or 0
+ * @flags: BPF_NIC_RX_*
+ *
+ * With BPF_NIC_RX_LEND the kernel can lend the frame to the stack. The driver
+ * must not write to the buffer or post it until bpf_nic_rx_busy() returns false
+ * for all of it. Without the flag the kernel copies the frame at once.
+ */
+__bpf_kfunc void bpf_nic_rx(struct bpf_nic_poll *poll, void *data__arena,
+			    u32 len, u32 hash, u32 flags)
+{
+	struct bpf_nic_queue *q = poll->q;
+	u32 offset = offset_in_page(data__arena);
+	struct bpf_nic_frame *f;
+
+	if (q->rx_count == poll->budget)
+		return;
+	f = &q->rx_frames[q->rx_count++];
+	*f = (struct bpf_nic_frame){
+		.data = data__arena, .len = len, .hash = hash, .flags = flags,
+	};
+
+	/*
+	 * A frame of valid length can run past the end of the arena, but not
+	 * past the guard area behind it. So there is no check of its end.
+	 */
+	if ((flags & BPF_NIC_RX_ERROR) || len < ETH_HLEN ||
+	    len > bpf_nic_max_frame(q->napi.dev))
+		return;
+
+	/*
+	 * bpf_nic_rx_frags() copies the head from the first page. Lend a frame
+	 * only if that page has the whole head and a byte for the first frag.
+	 */
+	if ((flags & BPF_NIC_RX_LEND) &&
+	    min(len, PAGE_SIZE - offset) > BPF_NIC_RX_HEAD)
+		f->page = bpf_nic_rx_page(q, f);
+	if (f->page) {
+		get_page(f->page);	/* the buffer is busy from now on */
+		net_prefetch(page_address(f->page) + offset);
+		return;
+	}
+
+	f->skb = napi_alloc_skb(&q->napi, len);
+	if (f->skb)
+		skb_put_data(f->skb, data__arena, len);
+}
+
+/**
+ * bpf_nic_rx_busy - ask whether the stack still has frames that were lent
+ * @poll: the argument of poll()
+ * @buf__arena: a buffer that the driver has not freed
+ * @size: its size
+ *
+ * One poll() can ask about 1024 pages. After that the answer is always true, so
+ * that an endless loop stays cheap.
+ *
+ * Return: false if no page of the buffer is in use, and it can be posted again.
+ */
+__bpf_kfunc bool bpf_nic_rx_busy(struct bpf_nic_poll *poll, void *buf__arena,
+				 u32 size)
+{
+	void *mem = PTR_ALIGN_DOWN(buf__arena, PAGE_SIZE);
+	struct bpf_nic_queue *q = poll->q;
+	struct page *page;
+
+	for (; mem < buf__arena + size; mem += PAGE_SIZE, q->rx_pages--) {
+		page = bpf_nic_dma_page(q->nic, mem);
+		/* The arena has one reference, and the mapping has one */
+		if (!q->rx_pages || !page || page_ref_count(page) != 2)
+			return true;
+	}
+	return false;
+}
+
+__bpf_kfunc_end_defs();
