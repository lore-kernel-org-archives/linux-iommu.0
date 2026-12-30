Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621381;
	b=si+4igC60JoPl0HF5bRsLJv7EduX1bjDNtAEkooQ9F+RAQxd5HVIzN7SLrJGTK+jIvuA
	 jLRf1Z4E54KrDZvKS4W5l+7kLIKu77A0378yxRBEwj+dDuHwoCUzTzkSbAAXzQvZk2s6C
	 A9ByiNtmVW9C6ANtH5wQ6mV32DF3e9l8ZtairwWkqjKRUDVehHmVheGr7pRSmcjrrZ3K1
	 3z7U0pZXztq3EybCsEuKYbE892nA5M4hNEX5JFnuVZ6DDaPeXEzLLfTwOI16meKGRXiyA
	 0vdl5rnG2gIv0ZXwmZePtkDyJ+0wKmvqy3Cz0Zxqp6QZF9h/jUZSuGPZFOe6kq8Psvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621381;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sEAAY94Lutsf/gZ6yynBDGUD/PhBwIID/gH7dugbiUM=;
	b=s7F/OLZFitVmGgY0Rvt3mefIs33lM+/o9KHKBd2u/xe/Sl5sWWUyqsNIOSUUZilN5YBg
	 y9Z9ASrzLHq4jt2hw5FCFqwmXhkgCgXg/yTJG6+se9vgaXhtN8tL4KsdyOp74d+u6vjaA
	 F7bmP4SGBfOta/embUMCCHo3A4kjoCQDbuVENlTiZG86BwfyOFosCAxzDuJ3FsMKPhokX
	 NwaBI7pWPMz5QqycbHJLEuFki/lXcf0b1dQU+dd7l6cDY4VTPaNMMOsrA9ECkp+I6ScVk
	 e8eut5OE8LoJ+zjEXPKwhGa9wx5NgbatQTXXajrxoiLKa76p47nGSMLlAx7Xe2B7y3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="HG93bJ/l";
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B7C606A688
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 09:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B7C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HG93bJ/l
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621377; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=sEAAY94Lutsf/gZ6yynBDGUD/PhBwIID/gH7dugbiUM=;
	b=HG93bJ/lfkPxVXh4GfT+BpWKOqgLvUqH/8Q2ZvlbJl+DMDZ7OLobBbV6znJX1iWJwBQpVXU3N8K3ALUf5sdB+LHbqj/yZWQHiCFcgb+X7wCCnLc4RBAQUseN02h3/m9zIHiAidCIH3BeNlOb71Nx6cM96o4oYRW9Q6R/H/K21j4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R671e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfOK_1798621374;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfOK_1798621374 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:55 +0800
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
Subject: [PATCH v4 4/9] PCI: host-common: Use locked reset during root-port recovery
Date: Wed, 30 Dec 2026 17:02:29 +0800
Message-ID: <e02336084a3807a4a1865cd92e92d235fb4ae79e.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

