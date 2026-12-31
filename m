Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF70606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHCLlCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F307610E862;
	Thu, 31 Dec 2026 20:48:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7F9210E862;
 Thu, 31 Dec 2026 20:48:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E917E601EB;
 Thu, 31 Dec 2026 20:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC541F000CA;
 Thu, 31 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798750113;
 bh=/4p+Hc74aFEn5NW5T3psJYMU/2sHRufLlHwsWZr9X9A=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VoHCLlCYsDturiwS/EJKN59R+ycT4mMNEMaaoBVvPx09ywgKekXO+X9N0MdkvGakL
 De9jiCVhRbdbwoSX7sT0ftHlOGeRmgPRlW014XfonrOivoXCbf9W+PcaO3lPzEOnp5
 4bgcXJDp47j8e6RxaJZ07iV8l14wa+YC5Ee+8PMg/j8PHASbM8SPu+si9BS1XYpxqj
 xVmEc65jkQ1gDiyf+hJ07EBBA5/owQDo42mNHJw64DebV2DNEmygk/AYF+jA9hy0YZ
 rMRwk2c4QTV+JAvAAlJW38os5p+gCTMbGF02Yt9AAGq0rnztrDdrPoL7EWNhaUkJ0G
 AgkVOKgm/unVg==
From: Danilo Krummrich <dakr@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: dri-devel@lists.freedesktop.org, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, Li Chen <me@linux.beauty>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
Date: Thu, 31 Dec 2026 21:48:28 +0100
Message-ID: <20261231204828.2678085-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261025213027.842978-1-marex@nabladev.com>
References: <20261025213027.842978-1-marex@nabladev.com>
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
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 25 Oct 2026 22:30:06 +0100, Marek Vasut wrote:
> [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] Revert "nouveau: pci: quiesce GPU on shutdown"
      commit: 4d4037e1b5ea

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
