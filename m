Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E9606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 23:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvMYx9Ic
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9841410E11D;
	Sat,  5 Dec 2026 23:01:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB6510E144;
 Sat,  5 Dec 2026 23:00:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF1B86025A;
 Sat,  5 Dec 2026 23:00:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201021F00A07;
 Sat,  5 Dec 2026 23:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796511653;
 bh=V73Wd8AgxAhIU13up9c7Xmfq3i75X824IPMtdlWxenU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=OvMYx9Icd8sFW77IANzwHBbX5wMfEQ+yxzQ8WqUEJknsItqDlePQvUIQ8LnMker4B
 6Uh2PidM7Ah1zMOlafBaA/tz0fJiL5gkrgkF9PZtjUBX6ociWfetL9xJ4cPwFvnmI1
 o+lf2CHkFobY4OgO+7678HxmrXbOEvQR2kL9GfLidum/JNRwwjOYpYmsCK53eZcBnO
 kIX3mhdP9LRvETJZq240t2v5PTlPH3+XwyDbG7xwqX0yvfjIVCm0gIbG6Z5HRZb0ax
 XAtrkk5Ef1IhJqMs4Fbat2tmXRoVwtMpY5mnCUD0REg7C2mLJT23AI9KNdZSYedG8c
 iiepIyTPBC0Jw==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Lud=C4=9Bk=20Habarta?= <habarta.ludek@gmail.com>
Cc: lyude@redhat.com, dakr@kernel.org, airlied@redhat.com,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST
 calculation
Date: Sun,  6 Dec 2026 00:00:49 +0100
Message-ID: <20261205230049.46732-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127234126.4539-1-habarta.ludek@gmail.com>
References: <20261127234126.4539-1-habarta.ludek@gmail.com>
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

On Sat, 28 Nov 2026 00:41:26 +0100, Luděk Habarta wrote:
> [PATCH] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: fix 64-bit divisor truncation in DP SST calculation
      commit: 55a36ac33a2c

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
