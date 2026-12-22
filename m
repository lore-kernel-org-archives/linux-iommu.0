Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904195;
	b=AR1iT7enn2aKB+o/grOGACuXNJTTtZRKDSlvmXxLkipxucRBJ8FWjneXLYVTvRZK0ggm
	 WLiaTmINEirL/P2fdMcBGk0N/+b9hbxl1N/vUW+r6dwuXr/zA+8iChy2wJsOZCVd+Np9q
	 nab8Vpii44G3nabLOY9xwAI76mC5Ez0cLtnxG6xZedlA+W17ZLOfKpHnfWAkKjsEV9bOS
	 LuVg2UrKdiue/ugVDe6HS2priIZYmD9MIIJJgfNPwr33MLh0Ky4cb9Ze2EE6pdSQw3WiK
	 pqeMSycC6IaASh5melF11Q8tYQuMff24nXW5sMQuJrZGuOHqYng+htkzbgvbjltGtRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904195;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mt3NMdZpRg37cgTE6HTYlZf0z5TDP0ZOqgzoq0YKFfQ=;
	b=qkSxX6dB5Dov9p+JLBILPPEoVjgHw5/yuF7C/aihgSR9Q0wVv/1jfsKGlchQb7kHgUl5
	 GQvLzYKpl/3aeSJtcx+ha2jl4IRJ2QqLW8w/nOhPNUrpAHpUr4KR2a8OO82ldu5NtGfMf
	 xd38klvwr/SQf9Z/pqUQwL7vxDul1Y/73/otOCo65+C0qiYby8XWLiOMnFpXUnUOIFWQ8
	 e398n8D5cFjU7lWpXFW0tPzCwt1JyewHrIvFnb5YEyrt1Sd4wNgz0ix4mX0qd8C8Ksh4s
	 +UCVQWI3vDBzlV87CFXgFLrUNxwMP/SMeq7VPgxEntJBfVrMJWx3grKJBaOnHq7BiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOKri5Ep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DD4606A68E;
	Tue, 22 Dec 2026 01:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOKri5Ep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D751F000DB;
	Tue, 22 Dec 2026 01:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904195;
	bh=mt3NMdZpRg37cgTE6HTYlZf0z5TDP0ZOqgzoq0YKFfQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IOKri5EpSrCLIYssLrN4KxGFco1FT1Sn5S/TOqipuXwVLu5hwzOrvJ+XxMXr+M6v7
	 w1ikLHMMazktCiVj3piW3PbBnuP/VEmwWZHkINU/7uvEDfNxONU4+e/J7rFDhtJnly
	 3WMorCFe/NBemMSzLKbqccDavRSzR76KqfmX0R0rqTwC32yMkDei3HVtX2Gc+ZiN8p
	 Tugb3An/fmRY6/8Rn0+6DMn9F3rbUWTWCCtOQWKOqvYSdI+5iPffoDxvp5K80seTvM
	 G9DpEMqkKi0a/9iHidfS0XXDwsTApu0WQr8ZTI22ZyIrrmHB3JfkHGYAOnGgJjrPmf
	 1AspjDz9NJhkw==
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 18/18] iommufd/selftest: Add test to verify iommufd
 preservation
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, YiFei Zhu <zhuyifei@google.com>, 
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, 
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-19-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-19-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:49:44 -0500
Message-Id: <179790418429.2593083.339981878881971807.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=666; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=waWrdRQlHEQjHS4odXxKJzzepNCHzljzGUAP1e5SVpY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdc7TBJedUPDOAbg4J83BtHjYAx5bmjKiqtCf
 OX3Ng9navCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynXOwAKCRC7dyhM23N6
 3lRfEAC4QFowbIJ1VDzEmhhfwOwuVfI62mRFr2YgLe9oJTh1rZnz2K0CpSb1+Z+FcB7LeFrG2kP
 EdfDllHvX9Th/EC+ZQGhAiiWrEn8H4XUVjwsKhLxwIkBNXiXLisprFCJGOtT9vs77atPkQu3HPJ
 5mO631Ukpy4uSqK2yZIusvCT9nnm7WgyH/hgPj9jXxTovwkyjjTV6f6ZjDkreLQZjsyfZaaHyhv
 3oxTyiuyn1eagqJrvN0cShsPYfyTciMH+WvG8ku/wM2vTyTiZbqGS/AAIaMVeAoAe1yaUwWDx3j
 F2/adb8DUw6Gyq4tDHdc/dUTBx8RLkB29B5lE/6RiV4Ir2FPK7vO35iWrTqV0BN5/O3NJmW5nXb
 9Ydsw+cs/tZ70yxBoS29sQW9nP6KmuTcmCG19tuVtxpHuwibgJABi2fgFJW8GnNvyLaJVbPlyiK
 BL6ajmfHMKr29w/8kWjSH0j0Lp/bX88cLY/BhIrMfN/uM/aWWneYS8zA0jJqOQtbyY402U0k3Y3
 2ZKMQm+I3zM2hm9isFe4j3M9Z2PxxEo8WSiPbhD7a0XEpotJROIhAKQU4kdeNZWssptOUtqCqdp
 533lny99w0P5iRUg3brWEpXfp7mERLz0V0wIIPepGYmhFwJsy9ed+BmmPWXaweqJ+k4szZhT/bA
 CKdbswjS96rxwIg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:48 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> Test iommufd preservation by setting up an iommufd with a HWPT and
> preserving it across live update. The test takes the VFIO cdev path of a
> device bound to the vfio-pci driver, binds it to the iommufd and attaches
> it to the HWPT that is marked for preservation. It also checks that the
> iommufd can't be preserved without its memfd or with hole-punched pages.
> 
> Add IOMMU_TEST_OP_LIVEUPDATE_PRESERVE_DEV to preserve the device, since
> the vfio cdev preservation is not available yet.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

