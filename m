Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677186;
	b=JeKm0u2EQk5pd7Cd1GZ0C85xmcONKOXF78qpiHa5w8QpZXFUAJqerQ4f0quqED+FAWRU
	 DgM4Y+BzdOjHSVytEmXtvrEdJ8ThRje/qdxQkHWLdOrG7Aa2y6nL9nOoYKkvTwkPVRQeL
	 BsZ2uU9WOFMID5Fe3Q8E1GFUN4HKU2yRov4y7lo5GhkAA614BCb/iOoTbzrLgBYUHnBDY
	 V+I/iB47Q8N7n+RIO8VzmMQiXAc5Gco3lpDecD9eduLsBMWXi8qyvy/V46X8OIK3N4Da8
	 eGqqUmXA48c6mp1OpNec0QZp0LyBS9ToSymBANFbKJNY8vAlKsIQcyhFQbjcUN59qzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGcnDTr2kjMNZ6lQ7792o2b1mO9ql4a+XmjNYauISAo=;
	b=KI0j3yiW6o7Nj4Jfp7qJI7EpY8/87AIWCOa/EEfffn/+K6bNmRY5xBMHh4HvFME4iCA6
	 NjtiJLGOqVfX2PtjIA16qPZ2pc0Ha7dcNzuVCILq4jEgR55wA15qrfEkxQePzTwztbqcD
	 KUniDvVBtDhUsDQOA0bd/3dhnqX4ncQ71e3W8xECHX4UpV595rDtWJy7jfDF5FMV0+HE4
	 txP47IQxqElJGJjfCr+O1paOqhcCz3gWdbDZpU5ZDOsSEw7MG5ZuhC6AHXfwO8S25jdry
	 k5xkfQyea/WuOH3yMEjTO6hjkKRpl8FPjRCLGquMjBPy0JG00Kdjzjk6OJz1/YX5t3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU5PaEGM;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFD6606A335
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 20:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFD6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU5PaEGM
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1649418a12.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 12:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677185; x=1797281985; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGcnDTr2kjMNZ6lQ7792o2b1mO9ql4a+XmjNYauISAo=;
        b=aU5PaEGMzisFg+o/HgviBrmYJKAOFbrf69LVwrV9QLDkHB89U3p2uU+NSivzKUT4k9
         ha5S4mB2yyhx5JmWVunkDpieDwa9JsjrGtwNzJ+NRH4FzvMGli43rjrLpkmoUsPKalV+
         G20F8yoIIigFFk7eDpooMFEBYIGR9Dxkv3txcFgvHaIFtCf036qzur4tZ7AlVQSyjVHd
         lNeoebIYgzzNmaX8XOgyyL+CmAIFiGcAAvuK91040SAXUHmow7SoC6nQ00UoiFtaTbIS
         tP88kw0oHM2TTkMlPnENl0krzujluISZN1iKQf4AfVjEmM2LsLHo/4x1pCzF3CX58H4H
         HATw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677185; x=1797281985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGcnDTr2kjMNZ6lQ7792o2b1mO9ql4a+XmjNYauISAo=;
        b=ho+w4wj7CBuFHDvcMRGe1wt7fO1qR7zpwCpTxf6Yr72mufQpeE5ODMQo4nXyxZ956P
         bGjx4nsF5jjdcj0kBfTr5JYtsktf/lDf3/UAaz4bCLxywkDDmk0iuNWO0MiL8wzGYNN5
         br4cYdILqWssbizovVq/btKJ1EX6reNAqphv6+XRmoLyqYAaVdDNvnC3gBWif58Y+lNi
         El9YVCh+VSfe2yA/6QdkfDJwcRnc3PRkCpgRWR1xa2f37HVUjtmC8wFN8uXMN5QoLGyE
         h1ucp3MsU5ZtzGsPwCFmx5YKsb2QKRXUtFD9TsIw1y5awCFcj+ubxMK7QOIXG3uKJomK
         +4TQ==
X-Forwarded-Encrypted: i=1; AL+hErHgRFIGdkzurJZ5mGZkW4WHn9/VotZX10rhAUQ7wBPjfyyocqLtgcI0hlK6gEV8bQu3but0pg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6dd1YHnx8aGuxTcx7HqJeSE0YDIq8pmixwL/j+GelkPrdZAOH
	0grAjlFWerzLNbGKKfWXqpOeiil/+XtDSco+SAgZ7o/x9PgIKkDOfuVN
X-Gm-Gg: AZFdTZeE/1L650yWh1OLY+q7+Q3s6kTtxc6zPJmTMPbZ6boGSQA8g+sJvHRoRGkVBOA
	cmVYlfFsCbXOaNMU3JBHUQF+HCayFgymZl4x6lLrUnzyYJpGoXzRiXyVa319B0fpRcIzldhqTAR
	R3TUMiBulV/FdZaATL9m6IMcscNny8aBgk5LlgyrSArPQcfwgk8bBRjTtQVwADintq+nHVKdUox
	LphPDX/PyEPLY/1ZjusjcFqYSfjOQHQNKd5+FpuvK7B6gRGAcE/6ofFJ12SUp+L1Lzp4Gd5tU4n
	W1fjvb+J/EmEWylfpGbBed4sIfalGucjuUKbsig2wI5IYWMRawbyTD4r705FSxgIJtJg+g7iZMP
	igLhg7LOnyXTcHXu1XpMO9jj/b3wCcsPF96fJgsrxoi9kqtJIIu/e15lOZP5RdzEMxbdL5+SGHD
	+m4qqsAvDhYdMnTThPvotOuGG7n76o3JBWE5PU9jn1aaQlTFmtyyR388Xp27s7kuWQPXNbEeXvW
	tiGnwen9vthYVXkQPzw/Kj+Q6bdhJw8dy2BoJwe31teV/OUgjNF4NAbG4lpWjvEeuR/aHyQux6C
	QTcBXPmKyWX6ZJooN70YcJmZE6AhTrWye6Zi9j4H859vtEMuuOfdrQYAVnPgQlGBHfsobfpfgN6
	3wOz2hU/+8gVOI5EZZtiHgf8vP0BrjRxGM3ScFsXVoWVjbRHMa/egG3buv8oiOmI84ujrBKz7Lg
	==
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr8845224a91.59.1796677185034;
        Mon, 07 Dec 2026 12:59:45 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm845205a91.2.2026.12.07.12.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:59:44 -0800 (PST)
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
Subject: [PATCH bpf-next 05/12] net: bpf_nic: Register the struct_ops
Date: Mon,  7 Dec 2026 20:58:51 +0000
Message-ID: <20261207205900.4033348-6-alexei.starovoitov@gmail.com>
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

Register the struct_ops. A bpf_link now controls a driver:

  bpf_link         kernel
  --------         ------
  create           starts the driver on the PCI function that it names
  update           replaces the driver and keeps the netdev. If the new one
                   does not start, the old one runs again.
  destroy          stops the driver and removes the netdev

Attaching takes CAP_SYS_RAWIO.

A bad access to the arena or an endless loop cancels the op. Make that an
error like any other: the op returns -ECANCELED, the kernel resets the
card and starts the driver again.

Add the kfuncs for registers, barriers and sleeping. Register accesses are
checked against the size of BAR 0.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 Documentation/networking/bpf_nic.rst |   1 +
 drivers/net/bpf_nic/Makefile         |   1 +
 drivers/net/bpf_nic/struct_ops.c     | 331 +++++++++++++++++++++++++++
 3 files changed, 333 insertions(+)
 create mode 100644 drivers/net/bpf_nic/struct_ops.c

diff --git a/Documentation/networking/bpf_nic.rst b/Documentation/networking/bpf_nic.rst
index 076d442767bc..5c3f8f384e94 100644
--- a/Documentation/networking/bpf_nic.rst
+++ b/Documentation/networking/bpf_nic.rst
@@ -237,3 +237,4 @@ Reference
 .. kernel-doc:: drivers/net/bpf_nic/dma.c
 .. kernel-doc:: drivers/net/bpf_nic/netdev.c
 .. kernel-doc:: drivers/net/bpf_nic/txrx.c
+.. kernel-doc:: drivers/net/bpf_nic/struct_ops.c
diff --git a/drivers/net/bpf_nic/Makefile b/drivers/net/bpf_nic/Makefile
index a8bd90611339..e8f4d2640bce 100644
--- a/drivers/net/bpf_nic/Makefile
+++ b/drivers/net/bpf_nic/Makefile
@@ -3,3 +3,4 @@ obj-$(CONFIG_BPF_NIC) += bpf_nic.o
 bpf_nic-y := dma.o
 bpf_nic-y += netdev.o txrx.o
 bpf_nic-y += pci.o
+bpf_nic-y += struct_ops.o
diff --git a/drivers/net/bpf_nic/struct_ops.c b/drivers/net/bpf_nic/struct_ops.c
new file mode 100644
index 000000000000..c8cbe91b5f9e
--- /dev/null
+++ b/drivers/net/bpf_nic/struct_ops.c
@@ -0,0 +1,331 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The struct_ops: attach, update and detach a driver. Also the kfuncs for
+ * registers, barriers and sleep.
+ */
+#include <linux/bpf_verifier.h>
+#include <linux/btf_ids.h>
+#include <linux/delay.h>
+
+#include "nic.h"
+
+static bool bpf_nic_reg_ok(struct bpf_nic *nic, u32 offset, u32 size)
+{
+	return IS_ALIGNED(offset, size) &&
+	       offset < pci_resource_len(nic->pdev, 0) &&
+	       !pci_channel_offline(nic->pdev);
+}
+
+__bpf_kfunc_start_defs();
+
+/**
+ * bpf_nic_read32 - read a register
+ * @nic: the device
+ * @offset: in BAR 0
+ *
+ * A hung device is slow to answer, so only ops that sleep can read.
+ *
+ * Return: the value. All ones if @offset is bad or the op is out of time.
+ */
+__bpf_kfunc u32 bpf_nic_read32(struct bpf_nic *nic, u32 offset)
+{
+	if (!bpf_nic_reg_ok(nic, offset, sizeof(u32)) ||
+	    time_is_before_jiffies(nic->deadline))
+		return U32_MAX;
+
+	cond_resched();
+	return readl(nic->regs + offset);
+}
+
+/**
+ * bpf_nic_write32 - write a register, after all earlier stores to the arena
+ * @nic: the device
+ * @offset: in BAR 0. Nothing is written if it is bad.
+ * @val: the value
+ */
+__bpf_kfunc void bpf_nic_write32(struct bpf_nic *nic, u32 offset, u32 val)
+{
+	if (bpf_nic_reg_ok(nic, offset, sizeof(val)))
+		writel(val, nic->regs + offset);
+}
+
+/**
+ * bpf_nic_write64 - like bpf_nic_write32(), for a register of 64 bits
+ * @nic: the device
+ * @offset: in BAR 0
+ * @val: the value
+ */
+__bpf_kfunc void bpf_nic_write64(struct bpf_nic *nic, u32 offset, u64 val)
+{
+	if (bpf_nic_reg_ok(nic, offset, sizeof(val)))
+		writeq(val, nic->regs + offset);
+}
+
+/**
+ * bpf_nic_dma_rmb - dma_rmb()
+ */
+__bpf_kfunc void bpf_nic_dma_rmb(void)
+{
+	dma_rmb();
+}
+
+/**
+ * bpf_nic_dma_wmb - dma_wmb()
+ */
+__bpf_kfunc void bpf_nic_dma_wmb(void)
+{
+	dma_wmb();
+}
+
+/**
+ * bpf_nic_sleep - wait for the device
+ * @nic: the device
+ * @usecs: how long, a second at most
+ *
+ * An op that is out of time does not sleep. If it goes on waiting, it spins
+ * and is cancelled like any other endless loop.
+ *
+ * Return: 0, or -ETIME if the op is out of time.
+ */
+__bpf_kfunc int bpf_nic_sleep(struct bpf_nic *nic, u32 usecs)
+{
+	if (time_is_before_jiffies(nic->deadline))
+		return -ETIME;
+
+	fsleep(min(usecs, USEC_PER_SEC));
+	cond_resched();
+	return 0;
+}
+
+__bpf_kfunc_end_defs();
+
+/*
+ * Any struct_ops program can call the barriers. The other kfuncs need a first
+ * argument that only the ops of bpf_nic get.
+ */
+BTF_KFUNCS_START(bpf_nic_kfuncs)
+BTF_ID_FLAGS(func, bpf_nic_read32, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_nic_write32)
+BTF_ID_FLAGS(func, bpf_nic_write64)
+BTF_ID_FLAGS(func, bpf_nic_dma_rmb)
+BTF_ID_FLAGS(func, bpf_nic_dma_wmb)
+BTF_ID_FLAGS(func, bpf_nic_sleep, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_nic_dma_map, KF_SLEEPABLE | KF_IMPLICIT_ARGS)
+BTF_ID_FLAGS(func, bpf_nic_set_info, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_nic_set_link, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_nic_rx_missed)
+BTF_ID_FLAGS(func, bpf_nic_tx_copy, KF_IMPLICIT_ARGS)
+BTF_ID_FLAGS(func, bpf_nic_tx_done)
+BTF_ID_FLAGS(func, bpf_nic_rx)
+BTF_ID_FLAGS(func, bpf_nic_rx_busy)
+BTF_KFUNCS_END(bpf_nic_kfuncs)
+
+static const struct btf_kfunc_id_set bpf_nic_kfunc_set = {
+	.owner	= THIS_MODULE,
+	.set	= &bpf_nic_kfuncs,
+};
+
+/* Find the device among those that are bound to bpf_nic, and lock it */
+static struct device *bpf_nic_get_device(const struct bpf_nic_ops *ops)
+{
+	struct device_driver *drv = &bpf_nic_pci_driver.driver;
+	struct device *dev;
+
+	dev = driver_find_device_by_name(drv, ops->device);
+	if (!dev)
+		return NULL;
+
+	device_lock(dev);
+	if (dev->driver == drv)
+		return dev;
+	device_unlock(dev);
+	put_device(dev);
+	return NULL;
+}
+
+static void bpf_nic_put_device(struct device *dev)
+{
+	device_unlock(dev);
+	put_device(dev);
+}
+
+static int bpf_nic_reg(void *kdata, struct bpf_link *link)
+{
+	struct device *dev = bpf_nic_get_device(kdata);
+	int err = -EBUSY;
+
+	if (!dev)
+		return -ENODEV;
+
+	if (!dev_get_drvdata(dev))
+		err = bpf_nic_attach(to_pci_dev(dev), kdata, link);
+	bpf_nic_put_device(dev);
+	return err;
+}
+
+static int bpf_nic_update(void *kdata, void *old_kdata, struct bpf_link *link)
+{
+	struct device *dev = bpf_nic_get_device(kdata);
+	struct bpf_nic *nic;
+	int err = -ENODEV;
+
+	if (!dev)
+		return err;
+
+	nic = dev_get_drvdata(dev);
+	if (nic && nic->link == link) {
+		err = bpf_nic_replace(nic, kdata);
+		if (err) {
+			/*
+			 * Go back to the old driver. bpf_nic_work() starts it,
+			 * since update_mutex is held here.
+			 */
+			bpf_nic_halt(nic);
+			nic->ops = old_kdata;
+		}
+	}
+	bpf_nic_put_device(dev);
+	return err;
+}
+
+static void bpf_nic_unreg(void *kdata, struct bpf_link *link)
+{
+	struct device *dev = bpf_nic_get_device(kdata);
+	struct bpf_nic *nic;
+
+	/* The link outlives an unbind of the device */
+	if (!dev)
+		return;
+
+	nic = dev_get_drvdata(dev);
+	if (nic && nic->link == link && nic->ops == kdata)
+		bpf_nic_detach(nic);
+	bpf_nic_put_device(dev);
+}
+
+static int bpf_nic_validate(void *kdata)
+{
+	const struct bpf_nic_ops *ops = kdata;
+
+	if (!capable(CAP_SYS_RAWIO))
+		return -EPERM;
+	if (!ops->probe || !ops->remove || !ops->open || !ops->close ||
+	    !ops->configure || !ops->service || !ops->xmit || !ops->tx_flush ||
+	    !ops->poll || !ops->irq_enable)
+		return -EINVAL;
+	return 0;
+}
+
+static int bpf_nic_init_member(const struct btf_type *t,
+			       const struct btf_member *member,
+			       void *kdata, const void *udata)
+{
+	u32 offset = __btf_member_bit_offset(t, member) / 8;
+	const struct bpf_nic_ops *uops = udata;
+	struct bpf_nic_ops *ops = kdata;
+
+	if (offset != offsetof(struct bpf_nic_ops, device))
+		return 0;
+	return strscpy(ops->device, uops->device) > 0 ? 1 : -EINVAL;
+}
+
+static int bpf_nic_check_member(const struct btf_type *t,
+				const struct btf_member *member,
+				const struct bpf_prog *prog)
+{
+	u32 offset = __btf_member_bit_offset(t, member) / 8;
+
+	if (prog->sleepable && offset >= offsetof(struct bpf_nic_ops, xmit))
+		return -EINVAL;
+	return 0;
+}
+
+/*
+ * A bad access to the arena or an endless loop cancels the op. The op then
+ * returns this error, and the kernel resets the device.
+ */
+static int bpf_nic_cancelled_retval(const struct bpf_prog *prog)
+{
+	return -ECANCELED;
+}
+
+static int bpf_nic_init_btf(struct btf *btf)
+{
+	return 0;
+}
+
+static int bpf_nic_stub(struct bpf_nic *nic)
+{
+	return 0;
+}
+
+static int bpf_nic_stub_probe(struct bpf_nic *nic, const struct bpf_nic_hw *hw)
+{
+	return 0;
+}
+
+static int bpf_nic_stub_configure(struct bpf_nic *nic,
+				  const struct bpf_nic_config *cfg)
+{
+	return 0;
+}
+
+static int bpf_nic_stub_xmit(struct bpf_nic *nic, struct bpf_nic_tx *tx)
+{
+	return 0;
+}
+
+static int bpf_nic_stub_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)
+{
+	return 0;
+}
+
+static int bpf_nic_stub_queue(struct bpf_nic *nic, u32 queue)
+{
+	return 0;
+}
+
+static struct bpf_nic_ops bpf_nic_stubs = {
+	.probe		= bpf_nic_stub_probe,
+	.remove		= bpf_nic_stub,
+	.open		= bpf_nic_stub,
+	.close		= bpf_nic_stub,
+	.configure	= bpf_nic_stub_configure,
+	.service	= bpf_nic_stub,
+	.xmit		= bpf_nic_stub_xmit,
+	.tx_flush	= bpf_nic_stub_queue,
+	.poll		= bpf_nic_stub_poll,
+	.irq_enable	= bpf_nic_stub_queue,
+};
+
+static const struct bpf_verifier_ops bpf_nic_verifier_ops = {
+	.get_func_proto		= bpf_base_func_proto,
+	.is_valid_access	= bpf_tracing_btf_ctx_access,
+};
+
+static struct bpf_struct_ops bpf_nic_struct_ops = {
+	.verifier_ops		= &bpf_nic_verifier_ops,
+	.init			= bpf_nic_init_btf,
+	.init_member		= bpf_nic_init_member,
+	.check_member		= bpf_nic_check_member,
+	.validate		= bpf_nic_validate,
+	.reg			= bpf_nic_reg,
+	.update			= bpf_nic_update,
+	.unreg			= bpf_nic_unreg,
+	.cancelled_retval	= bpf_nic_cancelled_retval,
+	.cfi_stubs		= &bpf_nic_stubs,
+	.name			= "bpf_nic_ops",
+	.owner			= THIS_MODULE,
+};
+
+static int __init bpf_nic_init(void)
+{
+	int err;
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
+					&bpf_nic_kfunc_set);
+	if (err)
+		return err;
+	return register_bpf_struct_ops(&bpf_nic_struct_ops, bpf_nic_ops);
+}
+late_initcall(bpf_nic_init);
