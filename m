Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677200;
	b=u1rPOGZ34ur9Pr3E/89dlMpoNW4DfzBcihXHPR6byMe1n0OZ5AfjCk+gyn5QlKosBAxW
	 VYfBIxJ8Yv7WKsNz2JWyazCqHr5hNfOsEr/aWnCE2jUONyi3Zxe3pSyD2hsNDyTAUjZqv
	 94r4Viqv1o/f7NQ7fOXSsg10puV6igcxisigqOgUdgHOTk51OxQ2mWs2xZMwLTcqUmtos
	 S5pyCuf2UHJWPLWZ3I5ZWSGLcLziCluAk/Ivq6w5CgJjGwQBF2LQasTzmndR4kVQ9V0vE
	 hNDC7hUnToR6s6PyKhNJt59qZDLnnmoBiJqC5YuwO5s1v4vKZd/7iV7c9Us3/7ql2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BOBYWua3idLKkWgZSFnJSE6DoHsUTrd83Ps6gwmQ95o=;
	b=Es//Cg8G0AQ0Fi8bhJFdghj17ME9k1YU0EOue8QrnzbrMEI4NZIrDbDLKayYyhn2miDx
	 91S6T8RK6TvDaVy1CvQ0siEeRrDj9Q+sED8r4hBdo3+yb4ppKIKboID5E2ge/7N66jB2h
	 VDek/pgl2lfD+mKQ/5+WzIjvzQxV1LkfymAPcFWwIdqbr0l+5qNMr5NkY7jyAQ3LGFIr6
	 +fjHkIKr8EzS/o8JTZ+WCTgH51BlqFVzJr63osRGzUtuWS7OlIWhpm2H+XSh0fV0kI6zo
	 hjfk7lcUkystp64WK4Cpvjty9k5A7sqR1UBaN7vsRDHpRp8vNgtebifuEu7gxDU2KZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWfpiAnf;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1F3606A32F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 20:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWfpiAnf
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1416542b3a.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 12:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677198; x=1797281998; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BOBYWua3idLKkWgZSFnJSE6DoHsUTrd83Ps6gwmQ95o=;
        b=tWfpiAnfHaPzFi3qXz/VWmx8tg6iK4nSPm5ZxZDqrEvL2ZHx8sx6i8mpw/ZNgFp+ed
         4yliNy/XnuEOARTRaEwnHULs0T0lUcR0ZB7oZW5uhTtehwSgzoNpq++BI5XcT3PQxARq
         DTahX/Sh0aceohEDrGawr1mPu2eNyvIhFCkwso/LQ1/BTfV293N6iQxBNIwxIvsemAiV
         olAz0ESwokjSSVM1nT17a+0dTyAxxgl98WxbofLWGU5Skn8+f1m16r2Wl5UDxq9kJnCu
         eefoxeCtIRfxPc7dGeRbj/C15ocM3Fg3cCaWZAss3eXS5cpGEQ3y+MHQ6SIsBMQDYZ9b
         cWuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677198; x=1797281998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BOBYWua3idLKkWgZSFnJSE6DoHsUTrd83Ps6gwmQ95o=;
        b=KP5FKMlmwgziIhIjo4QeAyFX9iln8119i3WJokG1jnCXCaLXThcKLxWqooZjQ7hxWN
         +2Z8xKWZw+M/DVX+W6qkJ8DI49R26kKIukyxzGDt627knxkyk/TK9oYZ8lpuPMPCc8zG
         p7iNkLw4CbXxW8LfeXcAxEguARQbfZ/OfFHLKHZeznzFoBpCaWlT8UD8eW2xERJhJT9t
         wKI4i3YcwYkmlqjWebs+e8oUYYg5rxReOv7sCnQihMBIADWJn7sDqV5UQALEPbbT5r4c
         Ze3XoBxPwXjUk768FUH7RJHqnCRyBeKYIlZeZX6VCrZUGpmjjFE4814ZOM6OzlDZJpt9
         jhOw==
X-Forwarded-Encrypted: i=1; AL+hErFeWqjy76n8qkFsW6mzyynXP2z+P5s15kfXxY1+IgSPo3ImuTCb4jelmUDlfbn0uwKnqemy8A==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3WJS+314DmxQl7s37eZMDU2VQOR7C4acXd7WWDEpvGKpsFz10
	QlH+vkmRWAAyotWAIbH1ldSRbslPbQECFXVSOVQXbbx56pHUxuExI2Hj
X-Gm-Gg: AZFdTZfPvK+fZMErxVl/huHxJ3Tb0k/+9gcmINswaVM9iJ8+Jc7XpP1mVXh/SkY7nOt
	LkCZ7lF59XaK/wZMXHtsz1yh4fNQsIwwQoDtZxdh/SODijVfgsapqPJcDIATHH0xUejVPMQfNcJ
	vDHxi8k72bJ/aYmCJMHVpiBz4Dqyme8pVWt2ULaOWhzPLih72okWws4Y24fvvAQ/Dx73nPIgVTr
	4X2YTKWvgIOppEZnPB7MuiVnmenna+MJJWK26w1nW+TC4fZgB90MYSwTwZyiPuMGgD2wdX3QK2x
	7sLMDtl891U61LcfBxVQKNcUt0r24o7KbJ5RSR/eQj+EJZgwn7ntK2A805f0WgUJIGoWXkxalOm
	RIENNDjLiakNEfOFNwZXKw5yoZonk3Uoz/qFRy9C+JmgoRsj70fG4rPaIc7GzkYGAcUWa5B2U9Q
	h60UamiWhLuPej5wnb59mS3uKo2msbkGcX57aknWYy4W6YbkEV5BfnjujxuBiK4KtXN/0qGPPfB
	sKLIhfGSjk4lYlMzonHzypr7TE7UZk0dx7E6Gt0D75hhXXfDtn2UZPZeeHU3vB9fR1RULXi66i3
	8OjMSd0XybL4UvNvm2xFcX7u3tE3ZAv4kspekJl9Yk2qf+zpoxX/yYAVczp60O13C9UlPR1mTZC
	AKbHm8E5B1EZr3OeXaDpsYkbEs9dMyR00MsRt/edRaAScF/aIdBo1Ugp+rHnfF7ROkEwBLhf2KA
	==
X-Received: by 2002:a17:90b:52d0:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b5e054940amr10603309a91.4.1796677196963;
        Mon, 07 Dec 2026 12:59:56 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c9a0sm787205a91.3.2026.12.07.12.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:56 -0800 (PST)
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
Subject: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
Date: Mon,  7 Dec 2026 20:58:53 +0000
Message-ID: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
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

Add a driver in BPF for the Intel 82576. QEMU emulates this card, so
everybody can run it. It is the example for other drivers.

It supports 4 queues with RSS, checksum offload, TSO, jumbo frames,
promiscuous mode and link state. It includes the register headers of the
driver in C.

It does not support the other chips of the family, multicast and VLAN
filters, flow control, SR-IOV, PTP and wake on LAN. It was tested only in
QEMU.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 drivers/net/bpf_nic/progs/igb.bpf.c | 564 ++++++++++++++++++++++++++++
 1 file changed, 564 insertions(+)
 create mode 100644 drivers/net/bpf_nic/progs/igb.bpf.c

diff --git a/drivers/net/bpf_nic/progs/igb.bpf.c b/drivers/net/bpf_nic/progs/igb.bpf.c
new file mode 100644
index 000000000000..2fd66159f1e4
--- /dev/null
+++ b/drivers/net/bpf_nic/progs/igb.bpf.c
@@ -0,0 +1,564 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * NIC driver in BPF for the Intel 82576 with a copper PHY. QEMU calls this
+ * device igb. Other drivers can use this one as an example.
+ *
+ * The descriptor rings and the buffers of each queue are in the arena:
+ *
+ *	send:     skb --igb_xmit() copies--> tx_buf --DMA--> device
+ *	                                       ^
+ *	                                    tx_ring, doorbell: igb_tx_flush()
+ *
+ *	receive:  device --DMA--> rx_buf --igb_poll() lends or copies--> skb
+ *	                            ^
+ *	                         rx_ring, doorbell: igb_clean_rx()
+ *
+ * The device sets DD (descriptor done) in the descriptor of a frame that it has
+ * sent or received, and interrupts. Then NAPI calls igb_poll():
+ *
+ *	igb_clean_tx()      report the frames that were sent
+ *	igb_clean_rx()      pass frames to the stack, post buffers again
+ *
+ * When NAPI is complete, igb_irq_enable() unmasks the interrupt.
+ *
+ * Derived from drivers/net/ethernet/intel/igb,
+ * Copyright(c) 2007 - 2018 Intel Corporation.
+ */
+#include "driver.h"
+#include "ethernet/intel/igb/e1000_regs.h"
+#include "ethernet/intel/igb/e1000_defines.h"
+#include "ethernet/intel/igb/e1000_82575.h"
+#include "ethernet/intel/igb/e1000_phy.h"
+
+/* The values of the C driver. Its other headers do not compile for BPF. */
+#define PCI_VENDOR_ID_INTEL	0x8086
+#define E1000_DEV_ID_82576	0x10c9
+#define IGB_20K_ITR		196
+#define IGB_RETA_SIZE		128
+#define IGB_RSS_KEY_SIZE	40
+
+#define IGB_MAX_QUEUES	4
+#define IGB_RX_RING	256
+#define IGB_RX_BUF	(10 * 1024)
+/*
+ * The tx ring is never full. A frame takes at most three descriptors, and one
+ * more for each 4K of its length. BPF_NIC_TX_* limit the frames in flight.
+ */
+#define IGB_TX_RING	2048
+
+/*
+ * A descriptor. e1000_82575.h has unions for the same layout.
+ *
+ *	                     lo                hi
+ *	rx, driver writes    DMA address       0
+ *	rx, device writes    RSS hash, type    length, status with DD
+ *	tx context           header lengths    MSS, TCP header length, command
+ *	tx data              DMA address       options, command, length
+ *	tx, device writes    reserved          status with DD
+ */
+struct igb_desc {
+	u64 lo;
+	u64 hi;
+};
+
+struct igb_queue {
+	/* poll() */
+	struct igb_desc __arena *rx_ring __cacheline;
+	u32 rx_next;
+	u32 frames_done;
+	struct rx_buf rx_bufs[IGB_RX_RING];
+
+	/* xmit() */
+	struct igb_desc __arena *tx_ring __cacheline;
+	struct tx_buf tx_buf;
+	u32 tx_next;
+	u32 frames_sent;
+	struct igb_desc __arena *last_desc[BPF_NIC_TX_FRAMES];
+};
+
+static struct igb_queue __arena *queues;
+static u32 nr_queues;
+
+static void igb_modify(struct bpf_nic *nic, u32 reg, u32 clear, u32 set)
+{
+	bpf_nic_write32(nic, reg, (bpf_nic_read32(nic, reg) & ~clear) | set);
+}
+
+static int igb_wait(struct bpf_nic *nic, u32 reg, u32 mask, u32 want)
+{
+	for (int ms = 0; ms < 100; ms++) {
+		if ((bpf_nic_read32(nic, reg) & mask) == want)
+			return 0;
+		bpf_nic_sleep(nic, 1000);
+	}
+	return -ETIMEDOUT;
+}
+
+static u32 igb_rx_flags(u64 lo, u64 status)
+{
+	u32 flags = 0;
+
+	if ((status & E1000_RXDEXT_ERR_FRAME_ERR_MASK) ||
+	    !(status & E1000_RXD_STAT_EOP))
+		return BPF_NIC_RX_ERROR;
+
+	if (BIT(lo & 0xf) & E1000_RSS_L4_TYPES_MASK)
+		flags |= BPF_NIC_RX_HASH_L4;
+	if ((status & (E1000_RXD_STAT_TCPCS | E1000_RXD_STAT_UDPCS)) &&
+	    !(status & (E1000_RXD_STAT_IXSM | E1000_RXDEXT_STATERR_TCPE |
+			E1000_RXDEXT_STATERR_IPE)))
+		flags |= BPF_NIC_RX_CSUM_OK;
+	return flags;
+}
+
+static void igb_clean_rx(struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	struct igb_queue __arena *q = &queues[poll->queue];
+	u32 i;
+
+	for (i = 0; i < poll->budget; i++) {
+		struct igb_desc __arena *desc = &q->rx_ring[q->rx_next];
+		struct rx_buf __arena *buf = &q->rx_bufs[q->rx_next];
+		u64 status = READ_ONCE(desc->hi);
+		u16 len = status >> 32;
+
+		if (!(status & E1000_RXD_STAT_DD) || !len)
+			break;
+		bpf_nic_dma_rmb();	/* read the frame after DD */
+		rx_buf_pass(buf, poll, 0, len, desc->lo >> 32,
+			    igb_rx_flags(desc->lo, status));
+
+		desc->lo = dma_addr(rx_buf_post(buf));
+		desc->hi = 0;
+		q->rx_next = (q->rx_next + 1) % IGB_RX_RING;
+	}
+	if (i)
+		bpf_nic_write32(nic, E1000_RDT(poll->queue),
+				(q->rx_next - 1) % IGB_RX_RING);
+	/*
+	 * More frames may be left, but their interrupt can be cleared already.
+	 * Set it again. It fires when igb_irq_enable() unmasks it.
+	 */
+	if (i == poll->budget)
+		bpf_nic_write32(nic, E1000_EICS, BIT(poll->queue + 1));
+}
+
+static void igb_clean_tx(struct bpf_nic_poll *poll)
+{
+	struct igb_queue __arena *q = &queues[poll->queue];
+	u32 sent = smp_load_acquire(&q->frames_sent);	/* see igb_xmit() */
+	struct igb_desc __arena *desc;
+	u32 i;
+
+	for (i = 0; i < BPF_NIC_TX_FRAMES && q->frames_done != sent; i++) {
+		desc = q->last_desc[q->frames_done % BPF_NIC_TX_FRAMES];
+		if (!(READ_ONCE(desc->hi) >> 32 & E1000_TXD_STAT_DD))
+			break;
+		q->frames_done++;
+	}
+	bpf_nic_tx_done(poll, i);
+}
+
+SEC("struct_ops")
+int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	igb_clean_tx(poll);
+	igb_clean_rx(nic, poll);
+	return 0;
+}
+
+SEC("struct_ops")
+int BPF_PROG(igb_irq_enable, struct bpf_nic *nic, u32 queue)
+{
+	bpf_nic_write32(nic, E1000_EIMS, BIT(queue + 1));
+	return 0;
+}
+
+static struct igb_desc __arena *igb_tx_desc(struct igb_queue __arena *q,
+					    u64 lo, u32 cmd, u32 info)
+{
+	struct igb_desc __arena *desc = &q->tx_ring[q->tx_next];
+
+	desc->lo = lo;
+	desc->hi = (u64)info << 32 | cmd;
+	q->tx_next = (q->tx_next + 1) % IGB_TX_RING;
+	return desc;
+}
+
+/*
+ * The checksum field holds the sum of the pseudo header. For TSO the device
+ * adds the length of each segment to it, so remove the total length.
+ * The device also fills in the IP fields that are cleared here.
+ */
+static void igb_tso_headers(const struct bpf_nic_tx *tx, u8 __arena *data,
+			    bool ipv4)
+{
+	u16 __arena *ip = (u16 __arena *)(data + tx->l3_offset);
+	u16 __arena *check;
+	u32 sum;
+
+	check = (u16 __arena *)(data + tx->l4_offset + tx->csum_offset);
+	sum = *check + (u16)~bpf_htons(tx->len - tx->l4_offset);
+	*check = sum + (sum >> 16);
+
+	if (ipv4) {
+		ip[1] = 0;	/* tot_len */
+		ip[5] = 0;	/* check */
+	} else {
+		ip[2] = 0;	/* payload_len */
+	}
+}
+
+/* Post a context descriptor. Returns the options of the data descriptor. */
+static u32 igb_tx_offload(struct igb_queue __arena *q,
+			  const struct bpf_nic_tx *tx, u8 __arena *data)
+{
+	u32 cmd = E1000_ADVTXD_DTYP_CTXT | E1000_ADVTXD_DCMD_DEXT;
+	u32 popts = E1000_TXD_POPTS_TXSM, tso = 0;
+	bool ipv4 = data[tx->l3_offset] >> 4 == 4;
+
+	if (tx->csum_offset == 16)	/* offsetof(struct tcphdr, check) */
+		cmd |= E1000_ADVTXD_TUCMD_L4T_TCP;
+	if (tx->mss) {
+		igb_tso_headers(tx, data, ipv4);
+		tso = tx->mss << E1000_ADVTXD_MSS_SHIFT |
+		      (tx->hdr_len - tx->l4_offset) << E1000_ADVTXD_L4LEN_SHIFT;
+		if (ipv4) {
+			cmd |= E1000_ADVTXD_TUCMD_IPV4;
+			popts |= E1000_TXD_POPTS_IXSM;
+		}
+	}
+	igb_tx_desc(q, tx->l3_offset << E1000_ADVTXD_MACLEN_SHIFT |
+		    (tx->l4_offset - tx->l3_offset), cmd, tso);
+	return popts << 8;
+}
+
+SEC("struct_ops")
+int BPF_PROG(igb_xmit, struct bpf_nic *nic, struct bpf_nic_tx *tx)
+{
+	u32 cmd = E1000_ADVTXD_DTYP_DATA | E1000_ADVTXD_DCMD_DEXT |
+		  E1000_ADVTXD_DCMD_IFCS;
+	struct igb_queue __arena *q = &queues[tx->queue];
+	struct igb_desc __arena *desc;
+	u32 left = tx->len, info;
+	u8 __arena *data;
+
+	data = tx_buf_copy(&q->tx_buf, tx);
+	if (!data)
+		return -EFAULT;
+
+	/*
+	 * QEMU takes padding for payload when it computes a checksum, so leave
+	 * the padding to the device. Only IPv4 can be that short.
+	 */
+	if (left == ETH_ZLEN && tx->l4_offset)
+		left = tx->l3_offset + data[tx->l3_offset + 3];	/* tot_len */
+
+	info = (left - tx->hdr_len) << E1000_ADVTXD_PAYLEN_SHIFT;
+	if (tx->l4_offset)
+		info |= igb_tx_offload(q, tx, data);
+	if (tx->mss)
+		cmd |= E1000_ADVTXD_DCMD_TSE;
+
+	/*
+	 * One descriptor for each 4K page: QEMU drops a descriptor whose data
+	 * is not contiguous in RAM.
+	 */
+	do {
+		u32 len = 4096 - dma_addr(data) % 4096;
+
+		if (len >= left) {
+			len = left;
+			cmd |= E1000_ADVTXD_DCMD_EOP | E1000_ADVTXD_DCMD_RS;
+		}
+		desc = igb_tx_desc(q, dma_addr(data), cmd | len, info);
+		data += len;
+		left -= len;
+		info = 0;
+	} while (left);
+
+	q->last_desc[q->frames_sent % BPF_NIC_TX_FRAMES] = desc;
+	/* Publish last_desc to igb_clean_tx(), maybe on another CPU */
+	smp_store_release(&q->frames_sent, q->frames_sent + 1);
+	return 0;
+}
+
+SEC("struct_ops")
+int BPF_PROG(igb_tx_flush, struct bpf_nic *nic, u32 queue)
+{
+	bpf_nic_write32(nic, E1000_TDT(queue), queues[queue].tx_next);
+	return 0;
+}
+
+/* Take or drop the PHY, which is shared with the firmware */
+static int igb_own_phy(struct bpf_nic *nic, bool own)
+{
+	u32 func = bpf_nic_read32(nic, E1000_STATUS) & E1000_STATUS_FUNC_MASK;
+	u32 mask = func ? E1000_SWFW_PHY1_SM : E1000_SWFW_PHY0_SM;
+
+	for (int i = 0; i < 200; i++) {
+		u32 sync;
+		bool ok;
+
+		/*
+		 * Ignore a timeout: an op that was cancelled can have left the
+		 * semaphore taken.
+		 */
+		igb_wait(nic, E1000_SWSM, E1000_SWSM_SMBI, 0);
+		igb_modify(nic, E1000_SWSM, 0, E1000_SWSM_SWESMBI);
+
+		sync = bpf_nic_read32(nic, E1000_SW_FW_SYNC);
+		ok = (bpf_nic_read32(nic, E1000_SWSM) & E1000_SWSM_SWESMBI) &&
+		     !(own && (sync & mask << 16));
+		if (ok)
+			igb_modify(nic, E1000_SW_FW_SYNC, mask, own ? mask : 0);
+
+		igb_modify(nic, E1000_SWSM,
+			   E1000_SWSM_SMBI | E1000_SWSM_SWESMBI, 0);
+		if (ok)
+			return 0;
+		bpf_nic_sleep(nic, 5000);
+	}
+	return -EBUSY;
+}
+
+/* Power up the PHY and let it negotiate with its defaults */
+static int igb_start_phy(struct bpf_nic *nic)
+{
+	int err;
+
+	igb_modify(nic, E1000_CTRL, E1000_CTRL_FRCSPD | E1000_CTRL_FRCDPX,
+		   E1000_CTRL_SLU);
+
+	err = igb_own_phy(nic, true);
+	if (err)
+		return err;
+	bpf_nic_write32(nic, E1000_MDIC,
+			E1000_MDIC_OP_WRITE | 1 << E1000_MDIC_PHY_SHIFT |
+			PHY_CONTROL << E1000_MDIC_REG_SHIFT |
+			MII_CR_AUTO_NEG_EN | MII_CR_RESTART_AUTO_NEG);
+	err = igb_wait(nic, E1000_MDIC, E1000_MDIC_READY | E1000_MDIC_ERROR,
+		       E1000_MDIC_READY);
+	igb_own_phy(nic, false);
+	return err;
+}
+
+static int igb_reset(struct bpf_nic *nic)
+{
+	bpf_nic_write32(nic, E1000_RCTL, 0);
+	bpf_nic_write32(nic, E1000_TCTL, E1000_TCTL_PSP);
+	bpf_nic_sleep(nic, 10000);
+
+	igb_modify(nic, E1000_CTRL, 0, E1000_CTRL_RST);
+	bpf_nic_sleep(nic, 1000);
+	igb_wait(nic, E1000_EECD, E1000_EECD_AUTO_RD, E1000_EECD_AUTO_RD);
+
+	bpf_nic_write32(nic, E1000_IMC, ~0);
+	bpf_nic_write32(nic, E1000_EIMC, ~0);
+	return igb_wait(nic, E1000_CTRL, E1000_CTRL_RST, 0);
+}
+
+/* The cards of this driver, for probe() and for the loader */
+const u16 pci_vendor = PCI_VENDOR_ID_INTEL;
+const u16 pci_devices[] = { E1000_DEV_ID_82576 };
+
+SEC("struct_ops.s")
+int BPF_PROG(igb_probe, struct bpf_nic *nic, const struct bpf_nic_hw *hw)
+{
+	u64 addr;
+	int err;
+
+	if (hw->vendor != pci_vendor || hw->device != pci_devices[0])
+		return -ENODEV;
+
+	heap_init(hw);
+	nr_queues = min(hw->max_queues, IGB_MAX_QUEUES);
+	queues = heap_alloc(nr_queues * sizeof(*queues));
+	if (!queues)
+		return -ENOMEM;
+
+	for (u32 i = 0; i < nr_queues; i++) {
+		struct igb_queue __arena *q = &queues[i];
+
+		q->rx_ring = dma_alloc(nic, IGB_RX_RING * sizeof(*q->rx_ring));
+		q->tx_ring = dma_alloc(nic, IGB_TX_RING * sizeof(*q->tx_ring));
+		q->tx_buf.mem = dma_alloc(nic, TX_BUF_SIZE);
+		if (!q->rx_ring || !q->tx_ring || !q->tx_buf.mem ||
+		    rx_bufs_alloc(nic, q->rx_bufs, IGB_RX_RING, IGB_RX_BUF))
+			return -ENOMEM;
+	}
+
+	/* A reset loads the address from the NVM */
+	err = igb_reset(nic);
+	if (err)
+		return err;
+	addr = bpf_nic_read32(nic, E1000_RAL(0));
+	addr |= (u64)bpf_nic_read32(nic, E1000_RAH(0)) << 32;
+
+	return bpf_nic_set_info(nic, bpf_be64_to_cpu(addr) >> 16, nr_queues,
+				MAX_STD_JUMBO_FRAME_SIZE);
+}
+
+/* Nothing to undo: a reset follows, and the next probe() frees the memory */
+SEC("struct_ops.s")
+int BPF_PROG(igb_remove, struct bpf_nic *nic)
+{
+	return 0;
+}
+
+static int igb_open_queue(struct bpf_nic *nic, u32 n)
+{
+	struct igb_queue __arena *q = &queues[n];
+	int err;
+
+	q->tx_next = 0;
+	q->frames_sent = 0;
+	q->frames_done = 0;
+	bpf_nic_write32(nic, E1000_TDBAL(n), dma_addr(q->tx_ring));
+	bpf_nic_write32(nic, E1000_TDBAH(n), dma_addr(q->tx_ring) >> 32);
+	bpf_nic_write32(nic, E1000_TDLEN(n), IGB_TX_RING * sizeof(*q->tx_ring));
+	bpf_nic_write32(nic, E1000_TXDCTL(n), E1000_TXDCTL_QUEUE_ENABLE);
+
+	q->rx_next = 0;
+	for (int i = 0; i < IGB_RX_RING; i++) {
+		q->rx_ring[i].lo = dma_addr(rx_buf_post(&q->rx_bufs[i]));
+		q->rx_ring[i].hi = 0;
+	}
+	bpf_nic_write32(nic, E1000_RDBAL(n), dma_addr(q->rx_ring));
+	bpf_nic_write32(nic, E1000_RDBAH(n), dma_addr(q->rx_ring) >> 32);
+	bpf_nic_write32(nic, E1000_RDLEN(n), IGB_RX_RING * sizeof(*q->rx_ring));
+	bpf_nic_write32(nic, E1000_SRRCTL(n),
+			IGB_RX_BUF >> E1000_SRRCTL_BSIZEPKT_SHIFT |
+			E1000_SRRCTL_DESCTYPE_ADV_ONEBUF |
+			E1000_SRRCTL_DROP_EN);
+	bpf_nic_write32(nic, E1000_RXDCTL(n), E1000_RXDCTL_QUEUE_ENABLE);
+	err = igb_wait(nic, E1000_RXDCTL(n), E1000_RXDCTL_QUEUE_ENABLE,
+		       E1000_RXDCTL_QUEUE_ENABLE);
+	if (err)
+		return err;
+	bpf_nic_write32(nic, E1000_RDT(n), IGB_RX_RING - 1);
+
+	/* The vector of the rx queue is in byte 0, that of tx in byte 1 */
+	bpf_nic_write32(nic, E1000_IVAR0 + 4 * n,
+			((n + 1) | E1000_IVAR_VALID) * 0x101);
+	bpf_nic_write32(nic, E1000_EITR(n + 1), IGB_20K_ITR);
+	return 0;
+}
+
+static void igb_setup_rss(struct bpf_nic *nic)
+{
+	u32 reta = 0;
+
+	for (int i = 0; i < IGB_RSS_KEY_SIZE / 4; i++)
+		bpf_nic_write32(nic, E1000_RSSRK(i), bpf_get_prandom_u32());
+
+	/* Four entries in a register */
+	for (int i = 0; i < IGB_RETA_SIZE; i++) {
+		reta = reta >> 8 | (i % nr_queues) << 24;
+		if (i % 4 == 3)
+			bpf_nic_write32(nic, E1000_RETA(i / 4), reta);
+	}
+
+	/* The hash takes the place of the raw checksum in the descriptor */
+	igb_modify(nic, E1000_RXCSUM, 0, E1000_RXCSUM_PCSD);
+	bpf_nic_write32(nic, E1000_MRQC, E1000_MRQC_ENABLE_RSS_MQ |
+			E1000_MRQC_RSS_FIELD_IPV4 |
+			E1000_MRQC_RSS_FIELD_IPV4_TCP |
+			E1000_MRQC_RSS_FIELD_IPV6 |
+			E1000_MRQC_RSS_FIELD_IPV6_TCP);
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(igb_open, struct bpf_nic *nic)
+{
+	int err;
+
+	igb_modify(nic, E1000_CTRL_EXT, 0, E1000_CTRL_EXT_DRV_LOAD);
+	/* An erratum: the device must not parse IPv6 extension headers */
+	igb_modify(nic, E1000_RFCTL, 0, E1000_RFCTL_IPV6_EX_DIS);
+	igb_setup_rss(nic);
+
+	/* A reset enables queue 0. Disable it until its rings are set up. */
+	bpf_nic_write32(nic, E1000_TXDCTL(0), 0);
+	bpf_nic_write32(nic, E1000_RXDCTL(0), 0);
+	igb_modify(nic, E1000_TCTL, 0, E1000_TCTL_EN | E1000_TCTL_PSP);
+	bpf_nic_write32(nic, E1000_RCTL, E1000_RCTL_EN | E1000_RCTL_BAM |
+			E1000_RCTL_MPE | E1000_RCTL_LPE | E1000_RCTL_SECRC);
+
+	/* MSI-X mode first, or the settings of the vectors do not stick */
+	bpf_nic_write32(nic, E1000_GPIE, E1000_GPIE_MSIX_MODE | E1000_GPIE_PBA |
+			E1000_GPIE_EIAME | E1000_GPIE_NSICR);
+	bpf_nic_write32(nic, E1000_IVAR_MISC, E1000_IVAR_VALID << 8);
+	bpf_nic_write32(nic, E1000_EIAC, BIT(nr_queues + 1) - 1);
+	bpf_nic_write32(nic, E1000_EIAM, BIT(nr_queues + 1) - 1);
+	bpf_nic_write32(nic, E1000_IMS, E1000_IMS_LSC | E1000_IMS_DRSTA);
+
+	for (u32 i = 0; i < nr_queues; i++) {
+		err = igb_open_queue(nic, i);
+		if (err)
+			return err;
+	}
+	return igb_start_phy(nic);
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(igb_close, struct bpf_nic *nic)
+{
+	return igb_reset(nic);
+}
+
+/* All multicast frames are received, the stack filters them */
+SEC("struct_ops.s")
+int BPF_PROG(igb_configure, struct bpf_nic *nic,
+	     const struct bpf_nic_config *cfg)
+{
+	u32 max_frame = ETH_HLEN + 8 + cfg->mtu + ETH_FCS_LEN;	/* two tags */
+	u64 addr = bpf_cpu_to_be64(cfg->addr << 16);
+
+	bpf_nic_write32(nic, E1000_RAL(0), addr);
+	bpf_nic_read32(nic, E1000_STATUS);	/* keep the writes apart */
+	bpf_nic_write32(nic, E1000_RAH(0),
+			addr >> 32 | E1000_RAH_AV | E1000_RAH_POOL_1);
+
+	igb_modify(nic, E1000_RCTL, E1000_RCTL_UPE,
+		   cfg->promisc ? E1000_RCTL_UPE : 0);
+	bpf_nic_write32(nic, E1000_RLPML, max_frame);
+	return 0;
+}
+
+SEC("struct_ops.s")
+int BPF_PROG(igb_service, struct bpf_nic *nic)
+{
+	u32 status, speed = 10;
+
+	/* The other port has reset the device, or the device is gone */
+	if (bpf_nic_read32(nic, E1000_ICR) & E1000_ICR_DRSTA)
+		return -ENETRESET;
+
+	status = bpf_nic_read32(nic, E1000_STATUS);
+	if (status & E1000_STATUS_SPEED_1000)
+		speed = 1000;
+	else if (status & E1000_STATUS_SPEED_100)
+		speed = 100;
+	bpf_nic_set_link(nic, status & E1000_STATUS_LU, speed);
+	bpf_nic_rx_missed(nic, bpf_nic_read32(nic, E1000_MPC));
+
+	/* Unmask vector 0, whose interrupt runs service() */
+	bpf_nic_write32(nic, E1000_EIMS, BIT(0));
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct bpf_nic_ops driver = {
+	.device		= "none",	/* the loader sets it */
+	.probe		= (void *)igb_probe,
+	.remove		= (void *)igb_remove,
+	.open		= (void *)igb_open,
+	.close		= (void *)igb_close,
+	.configure	= (void *)igb_configure,
+	.service	= (void *)igb_service,
+	.xmit		= (void *)igb_xmit,
+	.tx_flush	= (void *)igb_tx_flush,
+	.poll		= (void *)igb_poll,
+	.irq_enable	= (void *)igb_irq_enable,
+};
