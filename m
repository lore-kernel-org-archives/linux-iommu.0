Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944367;
	b=NTiIDY/7sghISDLsULZibmvjA3kepcwNXHBiDQtixpFQFEd7MFeQ6yvuA3nFsjaBWVzt
	 l3kNXrrrE+uT1O5i7IDh4ALdTviCHiFZkM8kUWCoIBqD54fc2Qwmn2ZAAh+BvMXqcRIyT
	 uiui/2ndL+/dFRPs7RdY2ke/GASog+h+g/YMxDj7sCJmVCADjxOmnaNllS2XgkKkeFnnA
	 l3b/kvD7guX2nJMhDbuUG+fJ0W3NRk4ptcxTCIBhXdViQsyXEdgzlE/MKpFY+39h11/s5
	 W1qf6xb9aL65LgNZY0iccIKcL/vuH+vdoLiHeZStCjmuSGzwbCh6rw2KQS1WWCKpgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944367;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=hgOjXfeMqsNNzzdtw7aENt1PqdJYz0sm26+/K5r9uNI=;
	b=TqphX2fjuyHLzXA8OIABZVDQjg30867OQ4tUG3tM7Uw3wZQyeyQLDs+gAzqtRJH/jCT+
	 M9hLEmHBS2YXfl8Ysfeo/3dnGQ/WexhFkeytmGWxgVEgPRhEf3W26XUncbQjm1JC8MCiB
	 hZIVWWvp0JsEbhNyBCPsDstoxtJzdOz5B38sftIpIRQdBi3zxh6kMbZHHzf8JUyzztSGs
	 VQFVH9JFRgiH+/sfnnMorh7RuAVaEYtNle9KF2UpqmgWJj8W8g/81zkNZJM+qkg2iWaXA
	 ixAOj5N55w68yPsI6oynxteDgxOe9if++mADKJTaiJ3i+kZafH0ndfRjVuLBR1DuRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMu6GIHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B22606A31A
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 23:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMu6GIHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5551F00A07;
	Thu, 10 Dec 2026 23:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944366;
	bh=hgOjXfeMqsNNzzdtw7aENt1PqdJYz0sm26+/K5r9uNI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fMu6GIHXk9vQ1Cl05mRdueCnav5FkvZZMtDPCsPqM/OdVE2ls3UIw0Nmrs9564Mg6
	 m2Wr8vTIEP+JOgIyyrtmNy7zHFvFD+CtEHgtvs5uuaRCroqEcP00Tufg0HVDV0RIYd
	 z3W6Wd1E09g3hjHHAAFsx6w1MfTT99SjabxQoBsr09KKAx92oVImfBKNfny3HpYMoa
	 7LenPf5PzGK8UwXNj51jI8dooS5zeKWpAWuc4K49UFJ/rqIjk+V2IERYURc9R6RLEU
	 s3tugF1S7i6t/EzeMjC6iI09iYT9EoSt56G2k56OVTwrWwUZjuSt4mI5XZokKyv1q/
	 4VkjZi7H0yNxg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E523A780043;
	Thu, 10 Dec 2026 18:12:45 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 18:12:45 -0500
X-ME-Sender: <xms:7TEba8QSFNobckqNN1aJkc65jHZsUSBgh_BFZ1Jesd5emL62LUYp4w>
    <xme:7TEba0nppgPFexPJ-Q6ZtZuV4jqL0I3aAuJ9APz8457IwgtkVRdbB6gK_2477fIc6
    gjHg9UEnw2gQsfrtPScVBuQ6Dk5KF7xbEqdqblSTBlCsy6ZlxXSnkUm>
X-ME-Proxy-Cause: dmFkZTFsxuoTv3wXytQk8BkjKTMNY7XMcgGmGzfl0OEsc4nszsFiy4iALXVF/syZjbGfF6
    ixIo9NukZWRJPZl4YcgPok3j53arANKlfTC0tXfilbRMMjvoGRdbcMMHyk0ZHxe4DWj7Ch
    fZGhqMdzz3U0Kytv+RHEpxRNqY/rZdWYbVQdFp5lvtZk7RsiVjAYO4abWiPRRcewwGDubA
    GEnwXvcXGk30zWY8wvt7Lasa0Bng6UBxZv6nbKuOWv51cNdMOpXrN4AAFrIxUdwjIu0Pl4
    DeZ7gNZwOArqgHMnCifechmW284M8O4PQJTROlKjMcN9omLg5rtN6MzJl1dwEjp9ZZhQK8
    Iu2vlEP1l/hGSh2huSISor1n5So7BNZ6Nx7YDiVAgXXglAWBdIpWMhhkUsWQbBj/V4NdlA
    1Z5MS5ykQnW8cfcMpmygO7zBnOssNZBL+e946YakBf5sph4bm+YjhODDe6YRFJdyqutZ5s
    35S3KylVD47GuFbtjS+QlPS4HsbH93B30fUpxKxN8kO0PW0ZrL3XWXzQLmC9JGyTDp1TX7
    D6ujoULHgFTAFCsdbcFdL2N5yjkJY8X7IIglsYtYZF6V0f8GSno6XtXxDQ1WBU+dV37G2U
    tuDgTfr/1PxEbYO4sZ2539nkbrLH6ttnAnUU+SNFlVaIuundGmSr2GpWbvEQ
X-ME-Proxy: <xmx:7TEba7LJH2PqZo_vPW5HGTLGYzRAu-LKSheYOxaMDlOqzRRSoEZb7Q>
    <xmx:7TEba_06hp6h9W0F_UYvAkdaYFSbksj4JtwLwpcZ9OYY2mHG1HyKxQ>
    <xmx:7TEbax5AFye8jXmuretpsfUlcvssj7RIrWbX1VHo6tsjAn8xaPbLSg>
    <xmx:7TEba4-gdvqp6H4Eb0aejqL0FfeDbFikhooh8a1QZZEsojgbs1xG4w>
    <xmx:7TEba4UycbKzeoef2dNcz8ODgBgvmnBqgn00uf2TSeDkFohu4OjVMOtX>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 994EEF60088; Thu, 10 Dec 2026 18:12:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AdzP3WW1w4mJ
Date: Thu, 10 Dec 2026 18:12:25 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>,
 "Joerg Roedel" <joro@8bytes.org>, "Vasant Hegde" <vasant.hegde@amd.com>,
 "Suravee Suthikulpanit" <suravee.suthikulpanit@amd.com>
Cc: iommu@lists.linux.dev, "Alex Deucher" <alexander.deucher@amd.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Message-Id: <20261210211946.31983-1-mason@kernel.org>
In-Reply-To: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
References: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
Subject: [PATCH] iommu/amd: Don't force identity mode for GPU VFs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The virtual functions of an older discrete AMD GPU are forced into
identity mode.

quirks_force_identity_mapping() is only meant for the GPU in an APU.
Since "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR",
it skips older cards, but their VFs have no ROM BAR. So a VF is mistaken
for the APU's GPU, and can also turn PerfOpt back on while that GPU is
assigned to a guest.

The fix used here is to skip the quirk for virtual functions. This
assumes that the GPU in an APU with PerfOpt has no VFs, because
assigning a VF to a guest no longer turns PerfOpt off.

Fixes: bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs only")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of Mario's patch.  The bots tested it
in QEMU with an emulated VF, but not on real hardware.

 drivers/iommu/amd/iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index d3d281170a50a..f5f5ea0feb6c9 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3246,8 +3246,8 @@ static bool quirks_force_identity_mapping(struct pci_dev *pdev)
 	if (bridge && bridge->vendor == PCI_VENDOR_ID_ATI)
 		return false;
 
-	/* Older dGPUs lack the integrated switch, but have a ROM */
-	if (gpu_has_rom_bar(pdev))
+	/* Older dGPUs lack the integrated switch, but have a ROM (VFs don't) */
+	if (pdev->is_virtfn || gpu_has_rom_bar(pdev))
 		return false;
 
 	/* It is the GPU in an APU, force identity domain */
