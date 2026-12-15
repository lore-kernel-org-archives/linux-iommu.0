Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306721;
	b=tn4Jub8LsAbftWraPlAiUiVwFVvqGLs5xziYBSqhh4PU2pb8QPx5my/kiiiaoHanJiP0
	 RYY8222lsC92VbZaQJPc7WmOmg5J1KfQhTOvGYkCR5QKAn4B9+rbfwFSAsp6VxaAEe7CZ
	 FJl6bGR/+U3J/7BuSIdm3s9JryH6u2DE7Vnt6I/x08tP1yDvKiTUolDBJzjPVo+akLCke
	 rgUswJcMLN3aqXEPbnsHn+4dySLLz0I/QcLmeFB6dZf2n+29h18sBxMlD4oDakIZeGVcn
	 Bv77Zlwm5nBEpqkF49u+CqHXfXmSdj0siyrcqJIiHTrtm67o60IwuRDLelO1qlqREhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
	b=XGnb3PjyrcFbnCFjImn4+mTe+C/1u38qLinVIx1f6iDQ5BvCNmzdt5ys4xOa6RVVgYnv
	 5VziJdv6/9aOi5wGc95AQ4iB/S4JCHIz/bJID2pKamJlfuIEup7aE5FMm2g36XokUoRlQ
	 K8Vyt8RcJksSiMZjksz8qC3y8UIFncc1ZliTohO7/vE1Un069OeQA+P0KGSrxDO8Mw8w7
	 /XJZ8LteaaH+YAak2jMx3X8wrqO9Ig2YaSPzb+GRgcJonucOr7ssMrmp/O5EojqONbB2d
	 fWw/vBG0FmXeq6sHsO1/EwqVYFdMnukjaMOdhNs8Jetq7fQXkmz5uytykEdPB7e2tTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RfJRvQOh;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F96D606A31F
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 03:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F96D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RfJRvQOh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso442872eec.0
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 19:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306720; x=1797911520; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
        b=RfJRvQOh4uh6RhslLHMu0yS2qXuo2IPA84QEFNFCVoAttP9fx8IHTZVGjNKWDGvR4h
         BHykerldzd34TkWoDEcsVog09NAvtNPLez69kJtCW39HREg9C4uZAiUyeA2zCklpLsUj
         iwytwQM/idAkaWjcBGAwFi8wCIv+6Ev/OBDllgwfftOMpZF0eAKoXzfMNaelLjM215j/
         cUyEsRZKZ5s8djF+CdJQ4LX0kcLGV4FJ3FFjBlTzkqjtimh1DnadhvAxyYu3XwPwie3t
         eQl4Obi93Sq7wkktfCV8x5dhXq8rpniTiNPkxEJVuS6QkjbPAlD4rUQEh7af647eAdWY
         9Rnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306720; x=1797911520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InrY1Kf3seZWHaj096jNqKOGLe3J6AER85HpDZ2kgpI=;
        b=FNx3uV0E3/UV0Qfp6O6SwXBeLGX8V2GYliaVtZ7Gjow8wcKDCLeSXz0IV9IA03d97m
         a29zWig3x5SjDu9myJjbo40cGrdr5n0mN0RX31kHvnMNi31msbilCY1PLgnKnls+brOg
         qZK7FXTjEGMmirDR4z/og8r5xQofcfDFFefnhHw1Wkscxf4Lxtsh/xlwwvgVb9+vouVd
         IwztcH4mMhwIATWcELhAnecNc1VEvFYH4I0JN7jfYN+W+0M52HNrKpiVOcsx3UPmzGFZ
         ZXqibQFPjoSz6iM94LsMl3CKTbdIMpXzrwIkx+pObhCqhlUFUx40Pq3WfQbU7Ih4pH1z
         uCyA==
X-Forwarded-Encrypted: i=1; AL+hErFYp17MXAAR33AQ8IvtWZj2LSRSzPKNI/PVnfUUHzehl8d9b1lO8JzZH9cDS+Ny3g4nzOtXMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyKEEHh2d6kzMFnXxb225+ZemA0ps77E8G2bFl1I4qZEnrlh4x
	4f1vxSKPL2Kcxmh6sHAfV94O3N2AaQXR246IQUJ3zAkk/s0PfJbGS8buZQP/aXLZgeITcG8Y2UZ
	78IQV5OU=
X-Gm-Gg: AZFdTZe7k7WA9gkJzUyG0xa8AuyGms3nLNxDJbWXstXsh3pzMDXdshWUZYlK2D14zf1
	4a1HYFNOdTVa0Ri3khzDbiEsCmjrjDK1C0ehtP52x3ToEkeZbJo/w4l0ih5ow3EG2p2/OLIK4pc
	DZMp0OZ/IuShOB2KveM/qmhKtodM/TityMqVe7RCDhhGhBltcVBxmb10i8lhMwPzd2xmleg+2HK
	osTxG8ChwWdFnYD/9j6h+ScLaBrhYY3s8xfRTbEA2HSaW6GnHya6u6Ni+jjus6SBAVKX0wS5WLh
	FNj12Vsl+Y05eR0y1e32A1gzSKp01ld5nsTiPpse843UK3Lr459oac4iIomzzFyvH7HWcqRN5c+
	Oqdo4jCMMRElgKNEA191F28OVIHcq5PiexRo5L26F8MpQ0d4mOGGQrB5qKZmtEpzuv/6MhYowy0
	L4gaw7sHgWVngNp8EC9wR9X9obrzL4WznlXj8T+P6U9FPszJtRVBM9BCFM8sfXqWF0od5+Kdlii
	eX3MtyT533IgqDk2hzGNgNUPMVG+T3JSqJzbTSxRprND+bf8Lwha0Lu0QoBMSP5fMuCRpDCuCZy
	QcGXZcA08CYMUIfp9oKRcnae+WPsrIUO4LRqyWFV/w==
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr994108eec.6.1797306719480;
        Mon, 14 Dec 2026 19:51:59 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:51:59 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH v17 0/2] RISC-V IOMMU HPM support
Date: Mon, 14 Dec 2026 19:51:52 -0800
Message-ID: <20261215035156.3008945-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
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

This series implements support for the RISC-V IOMMU hardware performance
monitor.

The RISC-V IOMMU PMU driver is implemented as an auxiliary device driver
created by the parent RISC-V IOMMU driver. Therefore, the child driver
can obtain resources and information from the parent device, such as
the MMIO base address and IRQ number.

It seems sashiko-bot is giving conflicting advice about whether to add
a lock to ->read(). No matter if we add it or not, the sashiko-bot always
suggests the opposite:

  - Taking pmu->lock in ->read() (which is literally the diff suggested
    here) was in v7-resend. It was rejected: a BPF program reading an
    IOMMU PMU event from NMI context via bpf_perf_event_read() invokes
    pmu->read(), and if that NMI lands on a CPU already holding
    pmu->lock in the IRQ handler or in ->add(), the read callback spins
    forever.
  - raw_spin_trylock_irqsave() in ->read() was the v13 answer to that.
    It was rejected in v14: on cross-CPU contention the trylock fails,
    ->read() returns without updating, and userspace silently gets a
    stale count.
  - The lockless form is what v15 and v16 are objecting to.

So the three obvious shapes for ->read() have each been rejected, in
each case for a valid reason. That is a strong hint that ->read() is
the wrong place to fix this: the actual root cause is that the
overflow handler may run off the bound CPU at all. PCI MSI/MSI-X on
IMSIC sets IRQCHIP_MOVE_DEFERRED, so the affinity change is only
recorded and takes effect on a later interrupt. Until then, the overflow
handler can run on a CPU other than on_cpu, which is what actually
breaks the prev_count/hardware-counter pairing that ->read() depends on.

Fix the actual race instead: split overflow handling into a hardware ack
that can run on any CPU (clear the OF bits and PMIP, record which
counters overflowed) and a software update that only ever runs on
on_cpu (update prev_count and reprogram the counter), bounced there with
irq_work when the interrupt lands elsewhere. prev_count is then only
ever touched on the same CPU, and with interrupts disabled, that ->read()
runs on, so the two cannot interleave and ->read() goes back to being
lockless like the rest of drivers/perf/.

v10 (75c5173ad403) already tried an irq_work bounce and was reverted in
v11 for CPU hotplug races. This version differs from it in three ways:

  - pmu->lock is kept. The hotplug race v10 hit is ->add()/->del()/
    ->start()/->stop() running on a different CPU while on_cpu is
    changing, not the overflow path - bouncing the IRQ handler does
    nothing for that, so it still needs the lock.
  - disable_irq() is not brought back. That line is IRQF_SHARED with the
    IOMMU's command and fault queues, and masking it stalls command
    completion and page faults. irq_work_sync() in the CPU offline path
    replaces it.
  - Both the overflow bit and PMIP are cleared in the ack stage, not
    deferred with the rest. ipsr.pmip only latches on a 0->1 edge of a
    counter's own overflow bit, so leaving it set would stop that
    counter from ever interrupting again until the deferred work
    happens to run.

Changed in v16:
- Rebased onto v7.4-rc7
- Add irq_work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v15:
- Rebasd onto v7.3-rc6
- Use devm_add_action() instead of devm_add_action_or_reset() for pmu
  unregister. Reported by sashiko-bot
- Move local64_set() before riscv_iommu_pmu_set_counter() in
  set_period(). Reported by sashiko-bot

Changed in v14:
- Rebased onto v7.3-rc5
- Support sparse counters and the different width of each counter
- Accecpt custom event ranges
- Verify IDT supported in event
- Add warning message if riscv_iommu_hpm_enable is failure
- Remove raw_spin_lock for ->read() flow

Changed in v13:
- Reorder the registration of cpuhp action

Changed in v12:
- Rebased onto v7.3-rc4
- Add raw_spin_trylock_irqsave for ->read() flow

Changed in v11:
- Rebased onto v7.3-rc3
- Add riscv_iommu_hpm_disaable to destroy aux dev before MSI is freed
- Fix CPU hotplug race risks reported by sashiko-bot as follows
- Re-validate pre_count after reading hw counter
- Move hwc-state into atomic critical section (pmu->lock)

Changed in v10:
- Optimize hi-lo-hi by do while for hypervisor case
- Add raw spinlock for cpu hotplug race and IRQCHIP_MOVE_DEFERRED
- Remove irq work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v9:
- Clear PMIP in irq handler on wrong CPU for re-triggering IRQ
- Add a lock in offline_cpu to avoid cpu hotplug race condition

Changed in v8:
- Rebased onto v7.3-rc2
- Add irq work mechanism for IRQCHIP_MOVE_DEFERRED case
- Filter multiple cycle event case

Changed in v7:
- Rebased onto the v7.3-rc1
- Remove raw spinlock
- Check CPU matching at the beginning of irq handler
- Add PERF_HES_STOPPED check before overflow handling

Changed in v6:
- Rebased onto the latest v7.3-rc
- Use sysfs_emit instead of cpumap_print_to_pagebuf
- Set up on_cpu and irq affinity by cpuhp callbacks
- Change type of on_cpu from unsigned int to int
- Reject filter operands of cycle event in event_init
- Check return value of counter number and  masks in probe
- Add raw spinlock for race condition (third commit)

Changed in v5:
- Pick up suggestions from sashiko-bot as follows
- Fix event group validation for sw event
- Bind IRQ to aux PMU dev instead of parent IOMMU dev
- Clear OF bit when event is NULL
- Improve hi-lo-hi patten
- Add back IRQF_SHARED flag due to mismatch
- Manage cpuhp and pmu register by devre

Changed in v4:
- Rebased onto v7.3-rc
- Use is_sampling_event() instead of accessing vairable directly
- Rename the matching name from "iommu.pmu" to "riscv-iommu.pmu"
- Change the naming of PMU device for avoid ":" in PCIe case
- Add suppress_bind_attrs attribute
- Remove IRQF_SHARED flag
- Set irq affinity to local CPU of IOMMU
- Allocate ID by IDA for auxiliary device
- Pick up suggestions from sashiko-bot

Changed in v3:
- Rebased onto v7.2-rc3
- Use hi_lo_writeq/readq to access register
- Pick comments from sashiko-bot as follows
- Set IRQ CPU affinity
- Remove IRQF_ONESHOT flag when request irq
- Adjust cycle event check by checking event_id field only
- Fix bug for group events verificaiton
- Fix KASAN issue about casting 32-bit variable to unsigned long pointer
- Clear IPSR pending bit before starting counter
- Clear OF bit in event selector register in irq handler
- Release irq by devm instead of explicit free_irq

Changed in v2:
- Rebased onto v7.2-rc1
- Use hi-lo-hi mechanism to read counter.
  Suggested by Guo Ren and David Laight

Changed in v1:
- Rebased onto v6.19-rc8
- Pick all suggestions and feedbacks from v1 series
- Add cpu hotplug implementation to avoid race enablement
- Move PMU-related definition from header to c file
- Change PMU driver to auxiliary device driver

Changed in RFC:
- Rebase onto v6.13-rc7
- Clear interrupt pending before handling interrupt
- Fix the counter value issue caused by OF bit in the cycle counter.
- Invoke riscv_iommu_hpm_disable() instead of riscv_iommu_pmu_uninit()
  in riscv_iommu_remove()

Zong Li (2):
  drivers/perf: riscv-iommu: add risc-v iommu pmu driver
  iommu/riscv: create a auxiliary device for HPM

 drivers/iommu/riscv/Kconfig      |    1 +
 drivers/iommu/riscv/iommu-bits.h |   61 --
 drivers/iommu/riscv/iommu.c      |   58 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   12 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1200 ++++++++++++++++++++++++++++++
 7 files changed, 1276 insertions(+), 61 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

