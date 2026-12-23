Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011847;
	b=UpX8Cy1RvEY7cXygBIZ7VmG/PkzUv6apSPNvYEre2SocykkDH+oEnNVEG7LXc7m32PXC
	 ZGXal1Iy75xso+KMlMkVjEKcEtl4GdEq3Y7dXmv3+FGgZPZ2XV47shRIyzAuo+RoY1xfd
	 zIJzR0DBWRx8CC0ng83MG+d3dcln5bSoR2Fijtb0a6D7vqlFxFUWTLCrxINaJcpodXkU8
	 9Wt8KhMJeML/pDLM1bP7lrJ+yCoMJeO2rfWUkQUZBw/n3h09YTQ5pLgPHWn2O4GaL9HLE
	 MQU4UDqAmavPaHFBdo2CJ2Qsb0L1DDfumNuGmXBq0TwvzMKVVoBuM0a+vqVldhvwy7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011847;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sEAAY94Lutsf/gZ6yynBDGUD/PhBwIID/gH7dugbiUM=;
	b=wsImwQuFBV6pKrXhiSahopQyuwZC9BNhx/qFhAnMEbTU7YpPOYX/kBs+rzUVnBUqDXaN
	 I0mvhf0hHZo8xLX8HKCGfPeQuU2o/vOrmoypO15/V/ZWnfmVhdw9Yc4hL9ufJSHtH9T5P
	 KLFcWmcOMCMRvxKSEPjKXacrmp99mIgH6AKkCAgV87SXy0oXLDtOgavCDs0/UCio/lV2l
	 E3LkYIpBoT6UeH8erl/jJwqoN+CHtKA+fAI71AvsDV+8KnAccw7UrdUDJG47dqGzPEUVH
	 kkb/Ekf+rlVVoVEX5zNZDtsmjDO2v+F55vx13k4dPHISnqZDhUF+algoKpgAZ0dCkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xrrTmOzR;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC30606A33B
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 07:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC30606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xrrTmOzR
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011840; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=sEAAY94Lutsf/gZ6yynBDGUD/PhBwIID/gH7dugbiUM=;
	b=xrrTmOzRsFZOmUe8oQhxrWvorzPpKidFLw14zd/HCY74SmiGRdWd61/cm4Z7vhYu4K38p/jBMZ2JqVyf627mc0kiyJJkEtalG4EfQxiweez6BAWYU0DZV9qeJnsWPxbkJqaar+h/r9HoFGFuHxepUdHyO4h5sGSsn2FH5X9S/jo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0l._1798011837;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0l._1798011837 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:43:58 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 4/9] PCI: host-common: Use locked reset during root-port recovery
Date: Wed, 23 Dec 2026 15:43:30 +0800
Message-ID: <20261223074336.1022834-5-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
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

The root-port recovery callback already holds pci_rescan_remove_lock.
Use pci_bus_error_reset_locked() so the public bridge reset can serialize
its subordinate bus capture without recursively taking the same lock.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/controller/pci-host-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pci-host-common.c b/drivers/pci/controller/pci-host-common.c
index 35ee51cf9d06..7885dbe0e2f7 100644
--- a/drivers/pci/controller/pci-host-common.c
+++ b/drivers/pci/controller/pci-host-common.c
@@ -330,7 +330,7 @@ static pci_ers_result_t pci_host_reset_root_port(struct pci_dev *dev)
 	int ret;
 
 	pci_lock_rescan_remove();
-	ret = pci_bus_error_reset(dev);
+	ret = pci_bus_error_reset_locked(dev);
 	pci_unlock_rescan_remove();
 	if (ret) {
 		pci_err(dev, "Failed to reset Root Port: %d\n", ret);
-- 
2.47.3

