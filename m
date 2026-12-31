Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9278B606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 19:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZihOHVM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 046DF10E702;
	Thu, 31 Dec 2026 19:46:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42C3110E6B7;
 Thu, 31 Dec 2026 19:46:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3044442F60;
 Thu, 31 Dec 2026 19:46:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1511F000C4;
 Thu, 31 Dec 2026 19:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798746365;
 bh=BRQCurC5SxO6DAiR7IIM5oPURcm3eZ6q1nLl+S4vBWY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VZihOHVMPJGtwjc40iKT9A3mnxWW1Ib9rp/X9i4f60JWGw+aHOnbFVgnZRt1gn1Av
 m4x8BRZ07h5hxf9eu3RYbd2L1rNhqQ6rjJ9O6WuiI/FtnmPTLCkHY30Ljr/jrHlDK6
 ZP8wUQuIgwkhZNbwQ8a073D3PAn+QkpBJGg3l8dPLc+G4eFdGJ63jRee85LomcpPh8
 2JrS2sQE2dBToKu/Nk/zrHoavxGnB0boGzK77HjZ8PgL2qwr+pOIgFlnOgX7UJ+fEU
 6zwNPtkW977C5wp0XxLy7ptmaWzFCy7qPFeqMYJusYSmNpxjXR6dvBgbsLFdba+5zB
 yfDpuOPpfk3Qg==
From: Danilo Krummrich <dakr@kernel.org>
To: liupeng <liupeng01@kylinos.cn>
Cc: lyude@redhat.com, dakr@kernel.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, linux@roeck-us.net, nouveau@karolherbst.de,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: (subset) [PATCH v4 1/2] drm/nouveau: Fix memory leak in debugfs
 init error path
Date: Thu, 31 Dec 2026 20:45:59 +0100
Message-ID: <20261231194559.2616530-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261010022006.28263-1-liupeng01@kylinos.cn>
References: <20261010022006.28263-1-liupeng01@kylinos.cn>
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

On Sat, 10 Oct 2026 10:20:05 +0800, liupeng wrote:
> [PATCH v4 1/2] drm/nouveau: Fix memory leak in debugfs init error path

Applied, thanks!

  Branch: drm-misc-next
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/2] drm/nouveau: Fix NULL dereference on pstate access
      commit: 73e21dbb0e09

      [ Reword the subject and commit message. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
