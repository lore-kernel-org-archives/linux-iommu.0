Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038360;
	b=dc8aIGX92lk3m4CCAFRiNnsqDqu7P12jrqsZAJn4zfAWpiyNNoOdfaemFWYcpON9vEmg
	 Ie2ixTkQvHAHmCnwwM2wKwS5535iqVS73f3oAlT5XAehJCULazhsdEDmS8MMTYwLg++dU
	 P1sCoKR9Qn6nprYZC4OEscOnLCeteWVunqmUDQRpU+PPuDtyk1XBMySfh6dFBpVhUkqg3
	 OUeSFK7tKxW3tFlXhiQ4thk3COl4jeXxPxSVUSkapwufHgL3Um/zJU+Azza3FEwFCYzHZ
	 QiBrwDvkuQognY52gerU/kZFHJtC7PRmzuPbreyAcNOWRUb06iXCJvbZ3oH2GNPZzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QA6ADo8TOPTVS6NEX6T4MaOJm4gErTFpvU5P0zNFLeg=;
	b=0K6orwjlTa8RL45Rhy2grmiVxXGtdrzEkck7Rp0EOH0C0ZkP0+z87ohnS1BL/sciyHaS
	 kiaZbP5a7peU5Ith8xWwhMtcDOJMH8ALc9W6XgWmheIKzva3gfBlxZnbLwZdlsTTs5PNj
	 fY+rjCqD9Qfa7vANvxX2JTMDXDrTuWSMfJbp74YtbZbCe4S0iUa5GIcdDPfQhDJ7Vp0Po
	 8wEKXcRxcJlCgGuzsqrpToaWlIVQPlMhzpBokNG8fqzKlxAs/6E6jxSpAg7cpFkVjWFqV
	 plH6R/82lr7SReXN94jgHERGQhgOJSV3/Z5C8x6wHi+cJsVuCk3P22o/S2OWeXT2Ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvtzjGTH;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC2606A33B
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFC2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvtzjGTH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04f61282dso47835335ad.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 03:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038359; x=1796643159; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QA6ADo8TOPTVS6NEX6T4MaOJm4gErTFpvU5P0zNFLeg=;
        b=mvtzjGTHfrtjzvV8Lr3rJJK9/42dlpBWqjYJQRT1rsmg2fE6a5G7iG4DUyje62Zr7B
         2a10YvvUC6edbRfFrL/8xI9YoYIoZa6Jk+RbaS9+roSPyQ9w5XbiN0L/gXSvHwQFHGk8
         mBQmr+FZ23oRlQ0rx2KnsqqkqRaDpaZUtJr8Ti3grLOImxWwsXDkO7egqy3Fesxv7+3r
         tSiIbTqI1eS4C014wmL6OW2WIRY1vv7cgEjhjqwcBjH6wq6DwM7Pirm9SCP1wdT7mpra
         eZRmzcKaj8Kat2mqPtA6m9FMAsepORKM/N6BNcx4IYSH3dbAE25t+dC8rL1PQ4QGcQBB
         CjGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038359; x=1796643159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QA6ADo8TOPTVS6NEX6T4MaOJm4gErTFpvU5P0zNFLeg=;
        b=CgwgL5HGqGjC9njyKAPDAWVMUBn1iSIl0o0KhW+Xa4cG0dkNKGDVxjmK4kvdqGLqtK
         sVh+CpHOT/NK5rNa6f2CSLnY+el3FLPyxwH0a0PpCskg1bKVert1r2CfiG57tXwbZuN0
         94++sMyi5UJuYxvQKfzTYAIG9AxAJJr59mGmVGim2ZbbRU85xfLuKAEtyZ1ADucYdfPu
         jzyeYF0AaFguR54qzsOWHwdiQS7vTjtvrIH4GFX13ZqXhxNloNS12C+q2EfaESOCVOvO
         A0XD4PpvCzSYruiDuElIwLVfikKXSwuNJ7825TSvfsH8EBiOqRtV+9O0MlLXCcRby1g+
         XU3w==
X-Gm-Message-State: APuU4Z8ut6VRTgRrgHGy0LGUKrWMlajGdlLFNT2aUXX2FYigERDUjMF9
	lSP1wpAfOqbnZUXTXo97P2lCA7MtrPtvyEcRk0lndH50KCWoqD87F/e/
X-Gm-Gg: AZFdTZdQSAlSQJEXyj1t2RbYOTEI1ulCXVGR0hFpLDwU6NsM6c/fEA7GmY6XH600HAA
	dXb23pkn5ZR/ACB8q61wToIQVtTSLzysQ11ONxAFt848+S2tyQV+RLWPWFvmbMszMlxWSSrlGMV
	KqFMF0tqTIICzHgvhRYhm6gem8RlfG478DJYxpxBkwopxLTxV9Xg64daNOLSd5vRjCcL+KbIHT8
	+nUmtZ9NM/Ncjn7h2awvXMt3VzSmmFbY3IdBpaAozf625EssFYwWcZfKGyZM3wOo+kjxxuWOxtB
	CkNxafBQ1HrRISVRJpQVJI4NaBeWMUP0cUp7T4zNmIqCVvT/HAC2Za0jbYjCfbFpvX1PZ6wTWAW
	v9+uj/2W+XYgdeu+d2hVHnLA7/7lYQkLE7kfWbZZsHs6JH30GhFur/tSVCUat4nyMPF+UJhWzwI
	h5xbsdvOFVMUJSSB7kQ6Ss9WZyVPuw1VkLeQp4L+aDL1xnSx9WAZoopX5ZML+2rrw5gCfoCW7V/
	QDvXpX0+MykUAUEL61LYhwExG9A1BfiVdU7uDYMfBIe/6LnlkPG1cjKeNXW67nMywkex6A/35ms
	BAUVE62IQtKuzoWmppJgCp+hrTDEDv8pKKjGOxs8v+VeBSpOJN5P0a2ng7lRlJK4evNH9CV3
X-Received: by 2002:a17:903:2984:b0:2ef:f656:2db8 with SMTP id d9443c01a7336-2f03f1a49ccmr342588925ad.30.1796038358494;
        Mon, 30 Nov 2026 03:32:38 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm165018705ad.22.2026.11.30.03.32.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 03:32:38 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: jgg@ziepe.ca,
	kevin.tian@intel.com
Cc: iommu@lists.linux.dev
Subject: [PATCH 1/2] iommufd: Move pinned_vm with the pages in IOMMU_IOAS_CHANGE_PROCESS
Date: Mon, 30 Nov 2026 19:32:31 +0800
Message-ID: <20261130113232.10091-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

iopt_pages_update_pinned() adjusts pages->source_mm->pinned_vm for every
accounting mode, including IOPT_PAGES_ACCOUNT_NONE, which is the mode
used when the mapping process has CAP_IPC_LOCK. Only the RLIMIT_MEMLOCK
charge is skipped for that mode.

IOMMU_IOAS_CHANGE_PROCESS does not take that into account.
need_charge_update() returns false for IOPT_PAGES_ACCOUNT_NONE, so the
pinned pages are neither added to the new mm nor removed from the old
one, yet change_mm() still switches pages->source_mm to the new mm. The
old mm keeps the pages in pinned_vm forever, and when the new process
later unmaps them, they are subtracted from an mm that never had them.

With CONFIG_IOMMUFD_TEST, a process that keeps CAP_IPC_LOCK maps 16
pages of a memfd with IOMMU_IOAS_MAP_FILE, forks, and the child issues
IOMMU_IOAS_CHANGE_PROCESS and then IOMMU_IOAS_UNMAP:

  after map:            parent VmPin 64 kB
  after CHANGE_PROCESS: parent VmPin 64 kB, child VmPin 0 kB
  after child unmap:    parent VmPin 64 kB, child VmPin 9223372036854775807 kB

and the parent still shows 64 kB after closing the iommufd.

The change_process selftest doesn't catch this because its fixture drops
CAP_IPC_LOCK, so the account_none variant actually runs in
IOPT_PAGES_ACCOUNT_USER mode.

Treat IOPT_PAGES_ACCOUNT_NONE like IOPT_PAGES_ACCOUNT_MM: the pinned
count needs to move whenever the mm changes. charge_current() and the
uncharge already handle this mode by only updating pinned_vm.

Fixes: 829ed626499c ("iommufd: Add IOMMU_IOAS_CHANGE_PROCESS")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 drivers/iommu/iommufd/ioas.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/ioas.c b/drivers/iommu/iommufd/ioas.c
index 8fb5271a9506..b873128fd48b 100644
--- a/drivers/iommu/iommufd/ioas.c
+++ b/drivers/iommu/iommufd/ioas.c
@@ -479,8 +479,8 @@ static bool need_charge_update(struct iopt_pages *pages)
 {
 	switch (pages->account_mode) {
 	case IOPT_PAGES_ACCOUNT_NONE:
-		return false;
 	case IOPT_PAGES_ACCOUNT_MM:
+		/* Both modes account in mm->pinned_vm. */
 		return pages->source_mm != current->mm;
 	case IOPT_PAGES_ACCOUNT_USER:
 		/*
-- 
2.43.7

