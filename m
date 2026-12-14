Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7FC606A681
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkaio0b+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77D6210F757;
	Mon, 14 Dec 2026 15:18:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6187110F738;
 Mon, 14 Dec 2026 15:18:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 496934367B;
 Mon, 14 Dec 2026 15:18:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB5A1F01570;
 Mon, 14 Dec 2026 15:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797261513;
 bh=wFlFy+mj3mC0YDtqQLpLogtfE0OQG1UGNKWycgbwRRU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=mkaio0b+3Izxu5M6R92WE4PTO1WlYU2kJintiHviC0TPhbg/Qc56j1Yy4fUnGj7Xl
 NW3HnH4ULXO2ZcFIIK7+LT5gRFyQ+a2LHAvTZecIM4p70+l1yrvJ42IBY1y9JaEXhY
 z7LB1ShUO5NAISjNxH5avpqkIcbCH1DQhnlYt2/40AvMvcsD3oeZxfXD+qVnNk3271
 Hw9fvKQ2Lg55/cA9OKo/gEKqshQoKYAyyT7wHJBaup1fgJlMqio0HcA0L17YNEcjAk
 V9t/WJX9mlK8DQRBHE8N8O98Jqou6CFCIqOZs8i4NgKvP//3d0pHw0jCrDS/3qhzm6
 tGxebUhxfNurg==
From: Will Deacon <will@kernel.org>
To: iommu@lists.linux.dev,
	Rob Clark <robin.clark@oss.qualcomm.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kernel-team@android.com,
 Will Deacon <will@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH 0/2] iommu/qcom+msm: Use identity domain for display/GPU
Date: Mon, 14 Dec 2026 15:17:05 +0000
Message-ID: <179725181517.344239.3629707910087543482.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029212344.346069-1-robin.clark@oss.qualcomm.com>
References: <20261029212344.346069-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 29 Oct 2026 14:23:41 -0700, Rob Clark wrote:
> Similar to what is already done in arm-smmu-qcom, match display and GPU
> compatible strings to pick identity domain type for them.
> 
> So far, we have an "evil twin" domain kicking around after drm/msm
> attaches it's own domain.  Until now, that has been relatively harmless.
> But it becomes a problem with [1] when we start using sg_dma_len()/
> sg_dma_address() for setting up mappings.  Which is required to avoid
> problems with CONFIG_DMABUF_DEBUG (dma_buf_wrap_sg_table()).
> 
> [...]

Argh, this caused me quite some grief as it conflicts with ("iommu/qcom:
Use identity default domains for the MSM GPU and display") by adding the
same stuff in a different part of the file. You even reviewed that one :/

Anyway, I think I untangled it all after running into the build failure.

Applied SMMU change to iommu (arm/smmu/updates), thanks!

[1/2] iommu/qcom: Use identity domain for GPU and display
      https://git.kernel.org/iommu/c/76c5490c99a7

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
