Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548822;
	b=XakE5B2EymxXYXpsrYEkeqm/MzKfoe1UAfk/BSqgLnwExBayuqEgwbOUic6nKSvA79Cq
	 Ldp4kFeV5wDbKbWbk0VplLHhhvJly1+ROUYd/pt6K57jHAYod1AH2APjGWrDhY1uYmgpR
	 UB03AeHk9KNkvuvkFg99qbVIbo51DCB5/epyyldr4LupZg/Ken//eYJMBywMWkPuC/Nw+
	 9INrqAr5Gy5KArOS35XE0Xr5B07fmsN2BqL7y0oRxnUx1QO2BGnVULTcleHCoEYUPeyqq
	 Xa42OEZprckutyxWnRiaicma9UKWg2xAQJBun9NpV+vgcdeFcka9lWhheIEGtfIHTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2AqPIX9kC4u174cyNGaYb8FdoboNjwlKrgGfEZEuSr0=;
	b=YvFDnTmcEWofnho5Fi7F6fQzasulSNvZSibuIE3Nrg6P2YulkCQ1Jzbo75rYq0j6ON8e
	 2boxxD5A85aHz4nOVzb0G7tKgq4eBLgaWgaULyGLGnJfGJP2asMNLIE0rIW/ou6ylyzHp
	 reCMexDms8sX7yHlnwaSdkVf5v3gRpKark0c8CMZQLNm9bBpPi3Ddckh8k6wGEoITvNpX
	 z8MTacfGC380wBrQCXDoEsVwhc6rZSXKpnCr7ZSYCTRcKDhYKccQJe4XBVQk09tb7hBeN
	 vRmEztcjmUUoIX1SxUIc+HFsBlRliPDgMNGz0Ydad6spkYlLfU/nesDkIAZ6TbP1XsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMn0JiCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB81E606A684;
	Tue, 29 Dec 2026 12:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMn0JiCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE8D1F000E7;
	Tue, 29 Dec 2026 12:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548822;
	bh=2AqPIX9kC4u174cyNGaYb8FdoboNjwlKrgGfEZEuSr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mMn0JiCe5KoB0laE8sJy9ewEv14lbBsmvOmJMu6pSqojsQLBDk/vMVeXGmURGzi7Z
	 VVvE4aby2neDAMc/SKwgaPk0pQdtc3sq25L77DL5wr5JTmPlo9VvxjgdrqekXHmcxn
	 rAAgZ/gldDitkaarIDMPYSYq8az97DE4/b0S4E9eEpwpINHagsirE/N2e2bE3oSLJj
	 4DOrkOtAtqrktRP/3ozgTcRK2MSw2f9H7NvVA91B+Vpms/yl68X6E7Cj9neaKmpwuP
	 4ZLBmzqyheCIoMDCBPoY9EAheOpkUcsFsl7NfX/ik5KjKZVasmCgpGJIaCwdCx364x
	 l9zpuIJg+zdYA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mina Almasry <almasrymina@google.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Ankit Soni <Ankit.Soni@amd.com>,
	Brian Norris <briannorris@chromium.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	iommu@lists.linux.dev
Subject: [RFC PATCH 2/2] genirq/test: Add spurious detection tests for threaded edge interrupts
Date: Tue, 29 Dec 2026 13:53:28 +0100
Message-ID: <20261229125328.27019-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229125328.27019-1-kaloz@kernel.org>
References: <20261229125328.27019-1-kaloz@kernel.org>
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

Check that an edge type interrupt stays enabled when each run of the thread
function handles thousands of interrupts.

Check also that the interrupts which arrive during a run are counted in
irqs_unhandled, that IRQ_HANDLED takes them back, and that they stay
counted after IRQ_NONE and with a second action.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 kernel/irq/irq_test.c | 144 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 144 insertions(+)

diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c
index e2d31914b3c4..fd8f0b98b3f6 100644
--- a/kernel/irq/irq_test.c
+++ b/kernel/irq/irq_test.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: LGPL-2.1+
 
 #include <linux/cleanup.h>
+#include <linux/completion.h>
 #include <linux/cpu.h>
 #include <linux/cpumask.h>
 #include <linux/interrupt.h>
@@ -218,11 +219,154 @@ static void irq_cpuhotplug_test(struct kunit *test)
 	free_irq(virq, NULL);
 }
 
+#define IRQ_TEST_TIMEOUT	(10 * HZ)
+
+struct irq_test_thread {
+	struct kunit		*test;
+	struct completion	entered;
+	struct completion	leave;
+	irqreturn_t		ret;
+};
+
+static irqreturn_t blocking_thread_fn(int irq, void *data)
+{
+	struct irq_test_thread *thread = data;
+
+	complete(&thread->entered);
+	KUNIT_EXPECT_TRUE(thread->test,
+			  wait_for_completion_timeout(&thread->leave, IRQ_TEST_TIMEOUT));
+
+	return thread->ret;
+}
+
+/* Without a primary handler there is one thread, forced threading or not */
+static int irq_test_request_thread(struct kunit *test, struct irq_desc *desc,
+				   struct irq_test_thread *thread)
+{
+	thread->test = test;
+	thread->ret = IRQ_NONE;
+	init_completion(&thread->entered);
+	init_completion(&thread->leave);
+
+	return request_threaded_irq(irq_desc_get_irq(desc), NULL, blocking_thread_fn,
+				    IRQF_SHARED | IRQF_ONESHOT, "test_irq", thread);
+}
+
+static void irq_test_raise(struct irq_desc *desc, unsigned int count)
+{
+	while (count--) {
+		/* A pause of more than HZ/10 would restart irqs_unhandled */
+		desc->last_unhandled = jiffies + IRQ_TEST_TIMEOUT;
+		generic_handle_irq_safe(irq_desc_get_irq(desc));
+	}
+}
+
+/* Returns with the thread in its handler. No KUNIT_ASSERT*() before irq_test_free_threads() */
+static struct irq_desc *irq_test_start_thread(struct kunit *test, struct irq_test_thread *thread)
+{
+	struct irq_desc *desc;
+	int virq, ret;
+
+	if (noirqdebug)
+		kunit_skip(test, "requires spurious interrupt detection");
+
+	virq = irq_test_setup_fake_irq(test, NULL);
+	irq_set_handler(virq, handle_edge_irq);
+	desc = irq_to_desc(virq);
+
+	ret = irq_test_request_thread(test, desc, thread);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	irq_test_raise(desc, 1);
+	KUNIT_EXPECT_TRUE(test, wait_for_completion_timeout(&thread->entered, IRQ_TEST_TIMEOUT));
+
+	return desc;
+}
+
+/* End a run and wait for the next one, an interrupt has to be raised before */
+static bool irq_test_end_run(struct irq_test_thread *thread, irqreturn_t ret)
+{
+	thread->ret = ret;
+	complete(&thread->leave);
+
+	return wait_for_completion_timeout(&thread->entered, IRQ_TEST_TIMEOUT);
+}
+
+/*
+ * free_irq() waits for the threads of all actions. Release them first and wake
+ * one which missed its wakeup.
+ */
+static void irq_test_free_threads(struct irq_desc *desc)
+{
+	struct irqaction *action;
+
+	for_each_action_of_desc(desc, action) {
+		struct irq_test_thread *thread = action->dev_id;
+
+		complete_all(&thread->leave);
+		wake_up_process(action->thread);
+	}
+
+	while (desc->action)
+		free_irq(irq_desc_get_irq(desc), desc->action->dev_id);
+}
+
+static void irq_spurious_edge_thread_test(struct kunit *test)
+{
+	struct irq_test_thread thread;
+	struct irq_desc *desc = irq_test_start_thread(test, &thread);
+	bool entered = true;
+
+	/* The thread handles 8192 interrupts at a time */
+	for (int run = 0; run < 20 && entered && !(desc->istate & IRQS_SPURIOUS_DISABLED); run++) {
+		irq_test_raise(desc, 8192);
+		entered = irq_test_end_run(&thread, IRQ_HANDLED);
+	}
+	KUNIT_EXPECT_TRUE(test, entered);
+	KUNIT_EXPECT_FALSE(test, desc->istate & IRQS_SPURIOUS_DISABLED);
+
+	irq_test_free_threads(desc);
+}
+
+static void irq_spurious_count_test(struct kunit *test)
+{
+	struct irq_test_thread thread, other;
+	struct irq_desc *desc = irq_test_start_thread(test, &thread);
+
+	/* Interrupts are counted while the thread runs */
+	irq_test_raise(desc, 4);
+	KUNIT_EXPECT_EQ(test, desc->irqs_unhandled, 4);
+
+	/* They stay counted after IRQ_NONE, which is seen at the next interrupt */
+	KUNIT_EXPECT_TRUE(test, irq_test_end_run(&thread, IRQ_NONE));
+	irq_test_raise(desc, 1);
+	KUNIT_EXPECT_EQ(test, desc->irqs_unhandled, 5);
+
+	/* IRQ_HANDLED takes back only those which arrived after that */
+	irq_test_raise(desc, 4);
+	KUNIT_EXPECT_EQ(test, desc->irqs_unhandled, 9);
+	KUNIT_EXPECT_TRUE(test, irq_test_end_run(&thread, IRQ_HANDLED));
+	irq_test_raise(desc, 1);
+	KUNIT_EXPECT_EQ(test, desc->irqs_unhandled, 5);
+
+	/* A new action restarts the count, with two of them nothing is taken back */
+	KUNIT_EXPECT_EQ(test, irq_test_request_thread(test, desc, &other), 0);
+	irq_test_raise(desc, 4);
+	KUNIT_EXPECT_EQ(test, desc->irqs_unhandled, 4);
+	KUNIT_EXPECT_TRUE(test, irq_test_end_run(&thread, IRQ_HANDLED));
+	irq_test_raise(desc, 1);
+	KUNIT_EXPECT_EQ(test, desc->irqs_unhandled, 4);
+
+	irq_test_free_threads(desc);
+}
+
 static struct kunit_case irq_test_cases[] = {
 	KUNIT_CASE(irq_disable_depth_test),
 	KUNIT_CASE(irq_free_disabled_test),
 	KUNIT_CASE(irq_shutdown_depth_test),
 	KUNIT_CASE(irq_cpuhotplug_test),
+	KUNIT_CASE(irq_spurious_edge_thread_test),
+	KUNIT_CASE(irq_spurious_count_test),
 	{}
 };
 
-- 
2.47.3

