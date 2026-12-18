Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.201.172.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554598;
	b=XMMDcrTsP3245DpMDBru8YTAPWnBXlS2g9EESP1QLJTqonUa8cF1Ip/FQlne1CicWlMM
	 7o2wXjLzqH8xdVftIBGvxUOxWreViszuoiaqnCPTClbXe6y0g7lMWfE+IHQs2J/0Mxzmv
	 5H/bBj8FVUjYvpeCrLXfO1LsqxuPiiKW4O2UIHcj94UM05RpykhYyz30AB9OvTkJ99Iz+
	 Ei83RTtFeCjFzebivcxW9tYKRmV8yLAaWGpRzBOOzYYUj5AvvPTC3ky1y2P+VNJ5Y4Q0p
	 miHvweGVXS9ipl+K8GcYPR8cfNecxjdaND4Sv5AuKcccbe6mKjz+f4yt/hIlSfIZkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554598;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-purgate:X-purgate:X-purgate-type:
	 X-purgate-Ad:X-purgate:X-purgate:X-purgate-size:X-purgate-ID;
	bh=+Znntm2P4ga47Vp/B40KxHvE+vp01XbeCpph45K71SU=;
	b=PQNe+XBEvgvkfGR6dftUL1PmGH4xGYz3ds6AAjFu3ilgbNnt0ge9s/GFq8maSHqjqwJG
	 8V0tNyALjdHR05mQnO5/p45brf+BNUPUQzPj0I1CkUP7WAgxG5JkBKcaiQOEjKQ8gD64x
	 dnHHwx0z1/9gxVDxaQ4ICXs4KwKHOhtEb3fP5Dvo1Sk8pKETW1tfAT8dizYTDG/30vV+U
	 BVaVibd22uanqSEqs8A3A3wVVX3h0WCKC4ly1ja5+9CRAHBNJvufp+JMT3yesUpGQPS8d
	 OkTKN1VLmkT0lDQlaZr+yXAhz2l37Rpf8vMOj6RQj1qRDj1SiF7x+Z0G8akF/sZAEug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.de;
	spf=pass smtp.mailfrom=mail.de;
	dkim=pass header.d=mail.de header.i=@mail.de header.a=rsa-sha256 header.s=mailde202009 header.b=1fdrj53r;
	arc=none smtp.remote-ip=62.201.172.57
Received: from shout11.mail.de (shout11.mail.de [62.201.172.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ABF606A32D;
	Fri, 18 Dec 2026 00:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ABF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.de header.i=@mail.de header.a=rsa-sha256 header.s=mailde202009 header.b=1fdrj53r
Received: from shout02.mail.de (unknown [10.0.120.222])
	by shout11.mail.de (Postfix) with ESMTPS id 8483524072F;
	Fri, 18 Dec 2026 01:43:10 +0100 (CET)
Received: from postfix02.mail.de (postfix02.bt.mail.de [10.0.121.126])
	by shout02.mail.de (Postfix) with ESMTP id 6383A2415AC;
	Fri, 18 Dec 2026 01:43:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mail.de;
	s=mailde202009; t=1797554590;
	bh=FKkFjSOhbWlpK43HNjOZQCF2g5vY95r44wxFe1Jv2ag=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:CC:Subject:Reply-To;
	b=1fdrj53r/pCcSuJ+FwMFAoNE5BpLme5aUpDSkQb02h+lW+Mem3/AUKklbbnWQ3Qvk
	 Lw4HASAVyGSjECaQz5UxM0c1f2X3lR4op+epN3x+gEJnBjI9vZ/DdECCeMLLuXx/2j
	 l8yJ3NLkIPsN8VIRf6ax4XFf1BG6KV6fklAbZfHpSGajMGYA+0LrL6tNZC5a/nG7ET
	 2NQ2bvQHgboQCF3QHLV4Rs1ZgU42tp74aaK0KCPnMmJapQk2+xC9fBOO3sPGUth0Gu
	 jSXVc+jOGQF2nE7WUZiC589GSVUqSkWiAZifBD7x3YkbwTdd0ij/6OWQY1du1SvxYV
	 u1JhJ0TkgY66w==
Received: from smtp01.mail.de (smtp01.bt.mail.de [10.0.121.211])
	by postfix02.mail.de (Postfix) with ESMTP id 3EC992405B5;
	Fri, 18 Dec 2026 01:43:10 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp01.mail.de (Postfix) with ESMTPSA id 718A12406ED;
	Fri, 18 Dec 2026 01:43:05 +0100 (CET)
From: Thies Jahn <thiesjhv2@mail.de>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/apple-dart: Reject stream IDs beyond the DART's stream count
Date: Fri, 18 Dec 2026 01:42:55 +0100
Message-ID: <179755457550.600.6748837817657374460@mail.de>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate: clean
X-purgate: This mail is considered clean (visit http://www.eleven.de for further information)
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 2214
X-purgate-ID: 154282::1797554590-86D848A6-238B0F71/0/0

From: Thies Jahn <thiesjhv1@gmail.com>

apple_dart_of_xlate() takes the stream ID from the first "iommus"
argument and sets it in the per-DART sidmap without checking it against
dart->num_streams. sidmap holds DART_MAX_STREAMS (256) bits.

A stream ID between num_streams and 255 is set in sidmap, but the stream
is never configured because the loops that program TCR and TTBR stop at
num_streams, so the error goes unnoticed. A stream ID of 256 or more
makes set_bit() write past sidmap: into the next stream_maps[] entry,
where it corrupts the dart pointer that for_each_stream_map() later
dereferences, or past the end of the kzalloc'ed apple_dart_master_cfg
for the last entry.

Only a broken device tree can trigger this, but it should fail cleanly.
Return -EINVAL for stream IDs that the DART does not have.

Tested with a userspace harness that compiles apple_dart_of_xlate()
unchanged from the tree under AddressSanitizer: stream ID 16 on a
16-stream DART was accepted and ignored, 256 left stream_maps[1].dart
set to 0x1, and on the third DART set_bit() overflowed the heap
allocation. With this change all three return -EINVAL and valid IDs
are unaffected. Not tested on hardware.

The bug was found, and the fix and this message were written, by an AI
coding agent (Claude) that I run; I reviewed the result and take
responsibility for it.

Fixes: 46d1fb072e76 ("iommu/dart: Add DART iommu driver")
Signed-off-by: Thies Jahn <thiesjhv1@gmail.com>
---
 drivers/iommu/apple-dart.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..fa095d8ab399 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -824,6 +824,11 @@ static int apple_dart_of_xlate(struct device *dev,
 		return -EINVAL;
 
 	sid = args->args[0];
+	if (sid >= dart->num_streams) {
+		dev_err(dev, "Invalid stream ID %u (DART has %u streams)\n",
+			args->args[0], dart->num_streams);
+		return -EINVAL;
+	}
 
 	if (args->args_count == 5) {
 		dma_addr_t length = ((dma_addr_t)args->args[3] << 32) | args->args[4];

base-commit: 426c963dc35117b206c5e74993efa201c8e8db85
-- 
2.47.3

