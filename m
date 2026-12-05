Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90331606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 21:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rpf51wvz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D935810E1A7;
	Sat,  5 Dec 2026 21:39:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EDDA10E1A7;
 Sat,  5 Dec 2026 21:39:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B676D4187E;
 Sat,  5 Dec 2026 21:39:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2464A1F0092B;
 Sat,  5 Dec 2026 21:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796506777;
 bh=JNJ7LUYv/rx1BWHTw2HuRq2g/N0V+FHG+i1+cDBPjaE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Rpf51wvzCGvQOXbK0+A/iwV/yoheP0YMuf2J/DJTGPIvu/Xb1VO05kzFEZ9D1V4H7
 V8Y893btve7Przf1h66GUErR8JwKHebIChk8w5Nb+WPsJsvhd/lGKL5wymqrAOkkXT
 gMt+Hx4iypD5jFxwXiGNFo+YFb3bVwBdZjCFJJaHJzdyaGxnkiBXH7yjfXFTKRj6WO
 srmmniifvFP/kZruVBOfFzb0bP7iIBo/omARGA0IxbyWKvhoG5MgR8fUMFbOJ9b+aO
 oJYhhd0qPPUo1qJviRyKrSuCTa70Q/qRmXzOwLJUmf3Qqwnch6ILyGQjZF1sCmxcXd
 rSzdP+Os+DI0w==
From: Danilo Krummrich <dakr@kernel.org>
To: Beomseok Kim <dilddream31@gmail.com>
Cc: nouveau@lists.freedesktop.org, lyude@redhat.com, dakr@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/nouveau: Clear fence channel in no-signaling path
Date: Sat,  5 Dec 2026 22:39:31 +0100
Message-ID: <20261205213931.7581-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260928081450.19340-1-dilddream31@gmail.com>
References: <20260928081450.19340-1-dilddream31@gmail.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Sep 2026 17:14:50 +0900, Beomseok Kim wrote:
> [PATCH] drm/nouveau: Clear fence channel in no-signaling path

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: Clear fence channel in no-signaling path
      commit: 91b0c2dc7d3b

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
