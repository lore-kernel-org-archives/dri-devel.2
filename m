Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A2E606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=NpBzqQ0y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D2FD10EA2C;
	Thu, 17 Dec 2026 08:04:23 +0000 (UTC)
X-Greylist: delayed 86439 seconds by postgrey-1.36 at gabe;
 Thu, 17 Dec 2026 03:11:23 UTC
Received: from a3i379.smtp2go.com (a3i379.smtp2go.com [203.31.37.123])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 241B810E1C2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=garrettmesmer.com; i=@garrettmesmer.com; q=dns/txt; s=s755781;
 t=1797390677; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=4SooZn0ohbGQBDF0/RvHLF9MB+RIiDYe9Aydy3xNols=;
 b=NpBzqQ0yri9Qei/4qPFn3a8gYMo4xLJHKrh9z2Rid0YRBOgfFOt5ZIqh0TbOfdjunndQd
 9/5iHGEUhO6LlOlW5Q+oL7yaGqp21EbtEhs99Zs1i1R3cCChiKz87kd3vFkhBEXNj75sjeB
 Z9N/bLaFKfmCu3e4PpLZlii1crxO57W2yg2sPjQsehd5tG+6wSG08Kcahr2g8SkGt984Xg4
 o2P/7jr04KjE26UPHkAoDsuqsrh7Gcn3NnEYW/vsxt48v/hJifGXkj4Uv4SxyWOegZXWFcf
 Iods6x8gmmnHb59fn2NLiOPwhIocQpVPdXOB2ZiYZFSTOPQE3JWExJ3o4GTA==
Received: from [10.215.242.251] (helo=garrett-desktop..)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <dev@garrettmesmer.com>)
 id 1xdfPc-AIkwcC8uxGB-mj8J; Wed, 16 Dec 2026 03:10:40 +0000
From: Garrett Mesmer <dev@garrettmesmer.com>
To: richardlanedev@gmail.com,
	alexander.deucher@amd.com
Cc: airlied@gmail.com, amd-gfx@lists.freedesktop.org, christian.koenig@amd.com,
 dri-devel@lists.freedesktop.org, harry.wentland@amd.com,
 linux-kernel@vger.kernel.org, mario.limonciello@amd.com, simona@ffwll.ch,
 siqueira@igalia.com, sunpeng.li@amd.com
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs (S3 resume leaves the secondary tile unlatched)
Date: Tue, 15 Dec 2026 22:10:21 -0500
Message-ID: <20261216031021.444381-1-dev@garrettmesmer.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214001317.461407-1-dev@garrettmesmer.com>
References: <20261214001317.461407-1-dev@garrettmesmer.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 755781m:755781aEzQDjJ:755781spEQWyBtaj
X-smtpcorp-track: wYlpkgysrU7h.5rLiYjXkfz2h.aJRDhA1IhqV
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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

Hi Richard and Alex,

Following up on my report, I have now tested on mainline. The S3 resume
problem reproduces on mainline without my change, and goes away with it.

I built on the latest mainline commit at the time of writing (0c96cc29d540
(7.4.0-rc7)) plus v5 1/3-3/3, which applied without conflicts. Kernel
config taken from Ubuntu 26.04's.

Without my change, the first S3 resume left the panel stretched. 0x4F1
reads 0 on the root link and the secondary's AUX does not answer. 12x
"dpcd_set_link_settings ... failed" plus "enabling link 1 failed: 15". This
matches what I saw on 7.0.0-48.

With the change from my previous mail, the issue is resolved.

Thanks,
Garrett
