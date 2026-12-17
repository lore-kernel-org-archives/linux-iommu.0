Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518773;
	b=f4uExSSREYnIg5dlTjp2RdR56r4Elee9yJPX+uYD8KLAJuUq1KlfafTFIug59f3erojV
	 UgLvT+Hy88ciNE/APKlimxWMEbDYHqi9X0WLA+yWYzPSdtpdShotseWNacQzjxSRfHTCi
	 AU/Hhv9DFSSoCeIqCKh06S903atPH7eWae8kX8fJJnVytpeh6g/RSw9alkDVhDHg9tLW0
	 rnlFvj/VyzzKV5pX5xbmJ3+029hDPxQXFJfFGWynSZI0T/W2JIz60NbdeyXc0cfgrosqq
	 vTkVpy/9HiQX9sJCOEyME2DMWYqz7LsWFfBYNIvvYv/m4/Z42AdxYDR34X1cb3k6YYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518773;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8BpOda6GTGqpoWKX9vx+KxzcSBiR6xIfnClsD/3zd48=;
	b=CIIEg95vlq/LZqt+cxtF/Cv7JaekB/s9rSgk7DwmXE4ZPoXnK1KB+VuQg3b8QscZZBp7
	 rEBgq/N7/JWCZHG9/XuPk3AcHUFfSq90HnEcZPnwwFVJLcLvcSPKe0Tqe05KAy0BPHz/1
	 +diOOdBzDPnhJI5MhywRqceaNGeMUA8A/GLdgZyo81R03TTxLo0NjJVMML+T2C7TUrwIe
	 4gqs4jPWU5N6YM3RcNxICLXbDG7BNPqMpIjW041qr1hsx5utxzA2dbujNj/fTo6VJjEPQ
	 1DEcgHtnbXihG0bEiwD9K7g9arW0Pv6X1dAPruTHy0pSnL0yyndE+yvsl3MhEUW7PvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=TXv8XAei;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E0B606A334
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E0B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=TXv8XAei
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797518762; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8BpOda6GTGqpoWKX9vx+KxzcSBiR6xIfnClsD/3zd48=;
	b=TXv8XAeiUU5DzfyygCfac44CQeQDPZwyx6aPmmSDP8jGo+mFllwh4qGE9m7ih3dKbmOhyJ51DeCKVdUmLO7jVkkVgXBA66tPWfE0TO/0GhDjyCQDIglwQsQHijbGf5rv+wJVCyt1mKfPH1UaXp7IIfMw12EMBkHfLgyNjicVf0Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHbphxD_1797518749;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbphxD_1797518749 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 22:46:01 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows
Date: Thu, 17 Dec 2026 22:43:44 +0800
Message-ID: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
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

Register the GA log overflow notifier exported by the AMD IOMMU driver
to compensate for wakeup notifications discarded on overflow, a gap
left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
single work item on system_dfl_long_wq coalesces overflow bursts
without blocking the IRQ thread; the long-running variant suits a scan
that may walk many VMs and vCPUs.  On teardown, unregister the notifier
before cancelling the work so no new work can be queued.

Walk vm_list under kvm_lock for the whole scan, with no allocation and
no VM references: vm_list additions and removals both happen under
kvm_lock, so a single hold keeps every VM alive, and kvm_vcpu_wake_up()
is an rcuwait wake-up that cannot invert against kvm_lock, mirroring
pvclock_gtod_update_fn().  kvm_vm_ioctl_create_vcpu() publishes each
vCPU with smp_wmb() before incrementing online_vcpus, so the iteration
only sees fully initialized vCPUs.  A long hold is acceptable because
GA log overflows are rare: the log is 512 entries deep and
commit b03500f03ea0 ("KVM: SVM: Generate GA log IRQs only if the
associated vCPUs is blocking") restricts GALogIntr to blocking vCPUs.
cond_resched() between VMs yields the CPU but not kvm_lock, so VM
creation and destruction are blocked during the scan; that is fine for
such a rare event.

The scan reads the IRR backing page directly, bypassing the irr_pending
software hint that hardware posting does not update, and wakes any
vCPU with IRR bits set.  No VM-level vendor filtering is needed: only
one vendor module can be loaded at a time, so vm_list contains only
AMD VMs.  Over-waking is harmless: kvm_vcpu_wake_up() is a no-op for a
non-blocking vCPU, and an over-woken vCPU re-evaluates with PPR masking
and re-blocks.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 arch/x86/kvm/lapic.c    | 42 +++++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h    |  1 +
 arch/x86/kvm/svm/avic.c | 24 +++++++++++++++++++++--
 3 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 68baefabe0f5..f4656a4cf691 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -834,6 +834,48 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_find_highest_irr);
 
+static bool lapic_has_pending_irr(struct kvm_lapic *apic)
+{
+	int vec;
+
+	for (vec = 0; vec < MAX_APIC_VECTOR; vec += APIC_VECTORS_PER_REG) {
+		u32 *reg = apic->regs + APIC_IRR + APIC_VECTOR_TO_REG_OFFSET(vec);
+
+		if (READ_ONCE(*reg))
+			return true;
+	}
+
+	return false;
+}
+
+static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	/*
+	 * Read the backing page directly: irr_pending is only a software hint
+	 * that hardware posting does not update.
+	 */
+	kvm_for_each_vcpu(i, vcpu, kvm) {
+		if (lapic_in_kernel(vcpu) &&
+		    lapic_has_pending_irr(vcpu->arch.apic))
+			kvm_vcpu_wake_up(vcpu);
+	}
+}
+
+void kvm_lapic_wake_vcpus_with_pending_irr(void)
+{
+	struct kvm *kvm;
+
+	guard(mutex)(&kvm_lock);
+	list_for_each_entry(kvm, &vm_list, vm_list) {
+		kvm_wake_vcpus_with_pending_irr(kvm);
+		cond_resched();	/* yields the CPU, not kvm_lock */
+	}
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_wake_vcpus_with_pending_irr);
+
 static int __apic_accept_irq(struct kvm_lapic *apic, int delivery_mode,
 			     int vector, int level, int trig_mode,
 			     struct rtc_status *rtc_status);
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index db071d0b172d..6bf8c96d486e 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -172,6 +172,7 @@ int kvm_apic_set_base(struct kvm_vcpu *vcpu, u64 value, bool host_initiated);
 int kvm_apic_get_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
 int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu);
+void kvm_lapic_wake_vcpus_with_pending_irr(void);
 
 u64 kvm_get_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu);
 void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data);
diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 96ca39c0045f..2427072d39a1 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -20,6 +20,7 @@
 #include <linux/kvm_host.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/sysfs.h>
+#include <linux/workqueue.h>
 
 #include <asm/irq_remapping.h>
 #include <asm/msr.h>
@@ -279,6 +280,19 @@ static int avic_ga_log_notifier(u32 ga_tag)
 	return 0;
 }
 
+static void avic_ga_log_overflow_scan(struct work_struct *work)
+{
+	kvm_lapic_wake_vcpus_with_pending_irr();
+}
+
+static DECLARE_WORK(avic_ga_log_overflow_work, avic_ga_log_overflow_scan);
+
+static void avic_ga_log_overflow_notifier(void)
+{
+	/* One work item coalesces overflows without delaying the scan. */
+	queue_work(system_dfl_long_wq, &avic_ga_log_overflow_work);
+}
+
 static int avic_get_physical_id_table_order(struct kvm *kvm)
 {
 	/* Provision for the maximum physical ID supported in x2avic mode */
@@ -1342,12 +1356,18 @@ bool __init avic_hardware_setup(void)
 		enable_ipiv = false;
 
 	amd_iommu_register_ga_log_notifier(&avic_ga_log_notifier);
+	amd_iommu_register_ga_log_overflow_notifier(avic_ga_log_overflow_notifier);
 
 	return true;
 }
 
 void avic_hardware_unsetup(void)
 {
-	if (avic)
-		amd_iommu_register_ga_log_notifier(NULL);
+	if (!avic)
+		return;
+
+	/* Stop the IRQ thread from queuing any more work before cancelling it. */
+	amd_iommu_register_ga_log_overflow_notifier(NULL);
+	cancel_work_sync(&avic_ga_log_overflow_work);
+	amd_iommu_register_ga_log_notifier(NULL);
 }
-- 
2.43.7

