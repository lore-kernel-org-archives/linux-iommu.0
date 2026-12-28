Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429265;
	b=NhxPXYSjRGSIYgTcQQZ6mhGfGIrhJQ34Ce5BiOjqawLjUSr7QTfLCmY9fgR0vIjNteeK
	 TaAUZYaDdUQwgiuCLN5XfsnN96hHFS03t5uq5L7R7WEhfKvVJfAP94ywi/LCwNxMZiINZ
	 iJJCqfmJFedK5ppJLVNn706nSukzBprUcKx2MOqIIQWYJjSI4HdOEfmwJoKWV3XYUjJlm
	 3VE4Ai2qzXbNnprQCkBA0jOMj09ImY2TW//coAJg9kzOXkvywAsBO/GL43t2yoTk8+0yM
	 8ATgmx127fC6i26fSGqzmebvWXTGZLLXONQV+344lqwAOeOykHQJi5Z2/DyE7vfDClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
	b=x0nv3lD7G0e5xGRbHRoLokFDdSGh1scPSqGk7AkS/8gTlxqpiKTGwcZik5nfi8NX+19i
	 u6rOBGJX9gK0qvtvcIWLmKQVrLMpHSN7ib1W0iiyYUJvEuUfmZ4HEfKSXu1wov/7KriDt
	 q6QNSK64XQo3Pai1DZ/3NbldMDzs5h0ZGqhqniTY3jsjvMJO3DY2hANBXVLl1fLYs4dRt
	 SMGcuFbDvGbVpBQQSSYPEHl2XQE8A0M3Ymkbjn4il53U38G4dZkyFIuRCVAPiw051Fw63
	 WgxpZE4IH3Shv3unLd7GqyscnvuS82LTpejWKmagL4y0M2JRvhV6hFPDzEB1yI+TCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b="Fc/3URKf";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC42B606A686
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 03:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC42B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Fc/3URKf
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so11846296eec.0
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 19:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798429264; x=1799034064; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
        b=Fc/3URKfk1HdGlsa0dSI1YKIXG/hEZk2zx2m1wDdnDLBNIHnuh98md0O9c3OJ8oriE
         KQvNNFe4XnwJTFGQcwvjvk8ExtZDQ62MMxY6u2KzWUdVum2AerBfVtNE0fDH2adAXzzC
         ewppS+FKd3eK8rnvBH5a6OneNDWxBnwqPKL46VZOHWttipuFSaSEJCtBn5GvRQZ5rBR4
         5vYlNCxwdak6UxF+z2+yzQVYNqcBnvy9E9JXpOJNNASm7pzQJ7iz+/mj4wWrbEcoyy1n
         UuJddqL2Ndzx1Fw/MxXL5nrlPIkfrp3kbvcF/7iZKzny/VR/WAnk7gr04yLufHJr0YXe
         jwWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429264; x=1799034064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldwT9aesmQZJ/VyjU6pZxxU9cAz24FsxhS76isiyB/o=;
        b=DnJ+P0RJzYJFzMfRmzXz0E9O+aGsLQfqXwFJ0oHS8bWdT2wP9v+HhXltn7srzblEpm
         e28+LRcamTZ5zfFD51SDAcTI8++AM6Tbb0ffeMDhzo+ULOCCv2DJmt9gSvoTdGuRFpEs
         CIYOdI8APqGNSiWm53MXbQ0fsjfNEN/2ENROXlRpiT/7e2HaB+w+Udm6MDCYoHwJNK5f
         i/gIrL/mK6hMKubvsfV1Itkmdg+Gl9irpf2vMJmHl7WNu1BmHaDCFC8lcKVXtA8Q/vt5
         /sNQoVFq3NgXDcZ7N9M1ITkhG6gyNYfjlSrwW7Zex+284bFT3EKvDIaiMMbr9kxSbIit
         NlSg==
X-Forwarded-Encrypted: i=1; AL+hErGvNzsV8VLCN34VX6OCeOaRzKfp8qOIC931Icz9WLE5e6Vt0oJoAsMjtb9/xIVy2EV4sg2TRQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGpf2mYmEiLhWMBSpw46OhHTkpsfDzKiiIuqS2AtyM5e08ZeTdB
	SILaoCyT4oZo8+B6tootCEpcL5lDlhuiOnccIe3IvBemjSnj4jdxGvmf+d/9ZBQD2+o=
X-Gm-Gg: AZFdTZeZBN+IyN/oOVXTINiVaYdwSFVsYhNhdmm3DMdCKGqZ/5NQZBEs94fKuQF7cDi
	0uXPQeIKRjeIZE0WLW8kFSIREePxxosupe65DWM/IptzTMmHzC884owexzV/9dTKl4UL97jSKPU
	qqTHjJPWAak4UcvszlkkmKLFgyyjZQRG3m6kcjGeyBgusTgk4JikRV3skcVrL4cEWVff6n4e2db
	mtdbzdRZbGLfPTsN564LFoYRH7YzfiC1rK8EJpM01C+AVEq8AWJ13E1Fc6RKbOK/SxBdTBwKzok
	cC9gB3fjXGVjaxPh26YQLDN1FTbs81MPgvhhoUyQiPIGTczGEJZMGgiZXankgZzSbn2j+tTuXUd
	T59II1vhs6BQOsBy4JFtj6isU0M7WiEwliFh5ySgOfzeX9HBCu7e0PImS94yi5lhgQRBypuFbP7
	RnZ7o0KTpwkNlav7tHToB9Ob3sPj3H4mNPWgv/9GfNwuWt2LLL7ntHCq02i/2//zWMCuMOroJV3
	vLlGCzEBmMy/EP/YxWk5LEEHV49wwytI7CW7Z0HtRm+uoF88eFOUzr6/onaZGKyfGFGW1itPDq1
	veGfg1rTvcFEHQG9NM//9yXzMsVN70JBYV3iP6a3OiFAEP3REVy2nLQXcZQQnj4=
X-Received: by 2002:a05:701b:4186:10b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c9b731bd69mr18361121c88.25.1798429263782;
        Sun, 27 Dec 2026 19:41:03 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm68811164c88.2.2026.12.27.19.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:41:03 -0800 (PST)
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
Subject: [PATCH v19 0/2] RISC-V IOMMU HPM support
Date: Sun, 27 Dec 2026 19:40:57 -0800
Message-ID: <20261228034100.3734698-1-zong.li@sifive.com>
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

Changed in v18:
- Update on_cpu before migrating the perf context
- Use a per-CPU irq_work, so that a work never runs on two CPUs at once
- Add a .shutdown callback to the PMU driver (hardening)
- Quiesce the HPM counters and clear ipsr.pmip on every IOMMU probe
All of the above reported by sashiko-bot.

Changed in v17:
- Rebased onto v7.4
- Request the PMU interrupt with IRQF_NO_THREAD
- Select AUXILIARY_BUS from RISCV_IOMMU_PMU
- Defer the overflow update to the CPU the event was added on rather than
  on_cpu
- Fall back to the closest online CPU when irq_set_affinity() fails
  (e.g. !CONFIG_SMP), and avoid rescanning CPUs on every online callback
- Inhibit the counter while reprogramming it on overflow
- Fix counts lost by ->stop() without PERF_EF_UPDATE
- Skip ->read() when no counter is assigned or the count is up to date
- Clear stale overflow pending bits in ->start() and ->del()
- Reset counters, OF bits and ipsr.pmip on probe and on teardown
- Reject config bit 63, and hardware without IOCOUNTINH.CY
- Initialise on_cpu before requesting the irq and read it with READ_ONCE()
- Fix IDA id leak when the HPM auxiliary device cannot be created
- Quiesce the HPM counters and clear ipsr.pmip in riscv_iommu_disable()
All of the above reported by sashiko-bot unless stated otherwise.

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
 drivers/iommu/riscv/iommu-bits.h |   63 +-
 drivers/iommu/riscv/iommu.c      |   80 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1344 ++++++++++++++++++++++++++++++
 7 files changed, 1448 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

