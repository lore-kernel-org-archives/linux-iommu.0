Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548815;
	b=Tym4eSzluD+X/GrjzNywJw0LoEuOJPYBTuLChBoTaRf5ICpXf5uQYuECLr7JWd68dfW1
	 K76ckjboZ0N9MA8oKA9VePMtQ8LARIg44w89jvdW3UHIkjkuC8cECAqtU8DrR0ZwnT/tj
	 aQtx79tuiZzGPzhcijK0JeRMpeVgSvQbWlcpPY3PetQMS4yivm4dH0HSVAYEVnlopgE9Q
	 Tq4LmId+EHLv1sgxYXztwePYEwUhmUkm6iabVZCfSSpfCIPT0N5oICnVnR7u2mPTmGIaY
	 Kc92EfhGztTsAbaAJtWUbC6JJBcH3EU4uAeF2C25USkOVSTpNwX5Q2E4pFisz0DRHCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0otVnFC+IIDPPUqt2/IVCcxMvtZYupVr9guKnU0ckeY=;
	b=g2rHAEtkmkDbQf7Va+cBCJ8RyoE+iQSeEQYU+rYEPv94vkinNx00XGBaei4oR7MKl7/4
	 AVj/XNO9waBOlvFODhAL1ocnMRhGo+VJC573/4qEy/YuVfdQ+cl4yArxXSBzHOdXjYKSM
	 YE9PzZxON/Bj0SE5dldarUWMHX6/HDGEHSBh7J7CQQG+apbkH7yNzBq2Q+h/bbmGHx1Gf
	 bDpcMR5Ch4YJixkHu9GxtVm9EFFJoLoiGPrkbRVXBxdUBQHu3JkknZEgSBWRseQHsIoHi
	 v6RB7XgCIHY+XddHRyWNQEmowrMpejbFFEkdZX6CVVnAilhQMRfwtaE3vrMsJJCkEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXHxPqa4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11B9606A31F;
	Tue, 29 Dec 2026 12:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXHxPqa4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5CD1F000D9;
	Tue, 29 Dec 2026 12:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548815;
	bh=0otVnFC+IIDPPUqt2/IVCcxMvtZYupVr9guKnU0ckeY=;
	h=From:To:Cc:Subject:Date;
	b=BXHxPqa4Z1vbgZEl1NUqwUAh45yltO44eg18+2usTJbbCKqlSlOMfcxlyHu4bSVpU
	 7UvxwEEjFg1MfglgPhlw4HgwUZ5zrXVHaxxohf8wrQLiKVbpbVUw/eA+sD3oPjY8EK
	 AnDw54tPttK1WXQ5VLCqSOz1szbfRbBUm79nKlFxQ7y9V3jZfaGTEAfq3oUfyaF+Y8
	 xxyKWEuoshoqmsqwRgdjwPykTedhhYv38/fexeeMGrbgrTeuCnz+ecXkt5wnNwusLE
	 NgDMkHQzupolkDjd1XVE4QWw4FrEV5TsrejnZDIajKzATCLn+3Uu18Hnb6bz8gH4Q6
	 3T9yXLb3jTbhg==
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
Subject: [RFC PATCH 0/2] genirq/spurious: Do not disable busy threaded interrupts
Date: Tue, 29 Dec 2026 13:53:26 +0100
Message-ID: <20261229125328.27019-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The spurious interrupt detector can disable an edge type interrupt
although its thread handles everything. The line is not masked while the
thread runs, and all interrupts but one during a run are accounted as
unhandled.

This happens with the 16550 of QEMU on PREEMPT_RT when several CPUs
write to the tty. One run of serial8250_interrupt() can then cover about
8000 interrupts. Mina Almasry [1] and Guanghui Feng [2] report the same
accounting problem with the AMD IOMMU driver on hardware.

Patch 1 takes these interrupts back when the thread returns IRQ_HANDLED.
One IRQ_HANDLED now counts for all interrupts which wait for a result,
so a mostly bad line can stay enabled. Lines with more than one action
are not helped, and a single run over more than about 99900 interrupts
can still get the line disabled.

Two simpler ways fall short: not accounting while the thread runs would
miss a stuck thread, and clearing the count at every IRQ_HANDLED could
keep a screaming line enabled.

This is an RFC because of one question: is the core the right place for
this? For the same reason there is no stable tag.

Tested in QEMU only. With four CPUs writing to the 16550, without
IRQF_SHARED, the line is disabled in 13 of 15 runs without the patch and
in 0 of 7 with it.

[1] https://lore.kernel.org/20261101062102.1000477-1-almasrymina@google.com
[2] https://lore.kernel.org/20261218145834.1269554-1-guanghuifeng@linux.alibaba.com

Imre Kaloz (2):
  genirq/spurious: Credit interrupts which arrive during a thread run
  genirq/test: Add spurious detection tests for threaded edge interrupts

 include/linux/irqdesc.h |   6 ++
 kernel/irq/irq_test.c   | 144 ++++++++++++++++++++++++++++++++++++++++
 kernel/irq/irqdesc.c    |   2 +
 kernel/irq/manage.c     |  12 +++-
 kernel/irq/spurious.c   |  47 +++++++++++--
 5 files changed, 205 insertions(+), 6 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

