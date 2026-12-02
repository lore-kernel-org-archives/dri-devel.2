Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19809606A68B
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=noQQqEOL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5991110E4C1;
	Wed,  2 Dec 2026 08:46:59 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A1A210E483
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796201212;
 bh=JzEhqohYI1bKLvrBw+4XtavhSvAsrrGaVORxv/V+GdE=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=noQQqEOLXRwHiuMa/faAiC10AShmN7/xlbwLQO4F2eejSVVjuH7AAbFD99ut3Or5S
 JL5/oeXh2+fOyVrASi85CdKkR0vVT0WIcqXpdot5mYTwgZFh/WhyLdtAfFjGUroKNE
 HfI1NTAvKen6VZQPHte2XAqXollp9eAE4r4lf09lNudq92rpfItRAmfQSbyZgRUqiV
 uyg4WsNoSej+IFlL8+xPnHpnNEW8SyacZA+HHEjeeON0Y888XoDvfL+NNW3XHuqwOr
 NBL0hkny3Jmyq/ZIIwwIspFKPHLvIRj5l8Oxy1cl/utz9lYxE2lO+npLySOCRKorST
 RzgIkBhZ2Nhig==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3687717E03F1;
 Wed, 02 Dec 2026 09:46:51 +0100 (CET)
Date: Wed, 2 Dec 2026 09:46:46 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Xianzhong Li <xianzhong.li@nxp.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand
 <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner
 <phasta@kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH v2] drm/panthor: Explode container fences to optimize
 pipelining
Message-ID: <20261202094646.7cac808f@fedora1.home>
In-Reply-To: <PA1PR04MB12199E5EAFD9467022C94F4FA924C2@PA1PR04MB12199.eurprd04.prod.outlook.com>
References: <20261201-panhtor-dep-skip-v2-1-1b38efda8a0d@collabora.com>
 <PA1PR04MB12199E5EAFD9467022C94F4FA924C2@PA1PR04MB12199.eurprd04.prod.outlook.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 03:41:17 +0000
Xianzhong Li <xianzhong.li@nxp.com> wrote:

> Hi Boris,
> 
> The v2 patch is causing kernel panic when run glmark2 on NXP i.MX95 board, can you please fix the kernel error?

Yes, I've already replied to myself saying this version is broken and
why. I'll send a v3 shortly.
