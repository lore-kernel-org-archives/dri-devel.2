Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13647606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rGgURyQA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C97810F7B1;
	Mon, 21 Dec 2026 16:49:54 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 255EB10F7B1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=r7S4BMgZLm1nTb+28Dfpa6K6+nxCTvIDGNttry6wiBs=; t=1797871788; x=2113231788; 
 b=rGgURyQACBW5UV7fOKhSxLdQaUN0+CFIuwAKRxn9vx1e8dAWr6+nc2RAJZhWKChZxruNTG27kUe
 2B0ONk8wnu0I38bpmyHy/NZcvzpyvamVayhzNF5xO7t6yyFkAwodBeJSj57ear3UYH2il0361F4p5
 3059JDcBuM0RbBP2nAtKk7pUECQ09AN9TMr6zURLGJHWFkiVFMBteadILNmgB7UIF50bHGY6U8jdz
 CwfrYTmEv+d6HBo10CCvUVbGBqRj5SRFuD407Vjxu3i2KeKeQLAGahVKYnCW4n+24oJUgJGDcZc0x
 wx7Vv76DnEpltzO98O4XFsHu9I+Lc9LzY9rg==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xfgZt-00000008lTr-409Q;
 Mon, 21 Dec 2026 17:49:38 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 Liviu Dudau <liviu.dudau@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2 0/4] drm/panfrost, panthor: Refuse to export WB_MMAP BOs
Date: Mon, 21 Dec 2026 13:48:35 -0300
Message-ID: <179787170959.4178989.15678582843604974418.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 22 Nov 2026 19:14:48 -0300, Maíra Canal wrote:
> This series follows up on the discussion in the V3D cached maps series
> [1], about how to handle CPU-cached BOs that are shared through dma-buf.
> 
> As pointed by Faith and Boris, when a buffer is shared through dma-buf,
> there's no way to ensure that a client will properly bracket their CPU
> accesses with DMA_BUF_IOCTL_SYNC. With WC mappings, waiting on fences is
> enough to guarantee consistency. However, with WB mappings, a missed sync
> can leave dirty cache lines behind, which another client can end up
> writing over.
> 
> [...]

Applied to drm-misc-next, thanks!

[1/4] drm/shmem: Add a drm_gem_shmem_sync() helper
      commit: 89e8c65d1215cc066de16a9c27f602a1cac66833
[2/4] drm/panfrost: Use drm_gem_shmem_sync()
      commit: 940a9bcf484360173721fe695f4b0739c8898342
[3/4] drm/panfrost: Refuse to export WB_MMAP BOs
      commit: 67660e3b8074fc4db1259020fef2d0e63017e4ff
[4/4] drm/panthor: Refuse to export WB_MMAP BOs
      commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83

Best regards,
- Maíra
