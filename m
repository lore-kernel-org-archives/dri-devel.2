Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1E7606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=EUAMiXnU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=T9U+SHfc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B07111257E;
	Wed, 16 Dec 2026 08:37:43 +0000 (UTC)
X-Greylist: delayed 654 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 17:52:05 UTC
Received: from bg-bga.cloudflare-smtp.org (bg-bga.cloudflare-smtp.org
 [104.30.16.160])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6589B10E2F3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:52:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797357125; d=y4sh.dev; mf=PGJvdW5jZXNAY2Yt
 Ym91bmNlLnk0c2guZGV2Pg==; rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=cf-bounce:rsa-sha256:XunCayPup5nY2d2NSca6lAtVuPbz4Yp+D9pa3irqJnyhUy+T
 N7DiQF6NcviedbSkhrJoVg55FXEQXTmJSzAIj4sTh2SvXxaPrSu4x29WP5MqxZbgrJ9gnsbJ
 SDgA3E9EGBHo/BVabRuhk8hfTJChjNEXDxUSioWhDimAmNLWJmHLfEWfnayrKIBKN7JZj9Rq
 DCDKr/Zt3kbU1jY0eK+pamM6961bHeil1gYL1kmAt83ryt2eY5BlGLgemEVsSU3WNySHe+i2
 mq8Y+QwdEnEz1h/1gg5fEnFqXPpUYDPb5li7hrV/skNxPV5LvSUfhTcl/L3kr+BlNciTJiem
 zfEciA==;
Message-Instance: m=1; h=sha256:uCUMtjWrov4LJVMGyBcRqtcHW1BBhIWfXF7slVIV
 Deg=:wXtukRyz2hJ5UJ9k98tys80cE/TAfDigef/3/hj3xQM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=y4sh.dev; c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357125; x=1797961925; bh=
 wXtukRyz2hJ5UJ9k98tys80cE/TAfDigef/3/hj3xQM=; b=EUAMiXnUQ/582ErgWyor/W1OlK0
 6RbuWWDcT4bqt5uahh4MAS8vKPfto32nubQgh3U+OsiBJ1YmMYeQ9D2Md6CWlJNo9HtYqw116n+
 K6Dg+/S4/n6iyXIJ9+QPOksOYypcC/ZDTsLDgYp1DzX/1tWhGwomqXBP0DZSkuRx5VI9eVbCiP4
 ZAdv5E/IABM7roV29mPfih38nkPrFBDhX/Ct84vexNsvCfUpGXt2X9DUWTWiQGcjHq3+Qcuxsng
 ajf/R5UU4QDYpckGMTeYeUj1oYk70TQc5EjE7aCXShJ5lTlOIo5puDAkjEV+JvRL3JwJ+FakMcU
 Oq50/Gj/I1E8stw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org;
 c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357125; x=1797961925; bh=
 wXtukRyz2hJ5UJ9k98tys80cE/TAfDigef/3/hj3xQM=; b=T9U+SHfco7w3nBDHUKSl9pRvjFd
 ZoHPH6IySAqBjuZJbif1Xw92B39sjVehB7eb7QJcw3YRjmEs6STNqWRBLeEfa/9QQkj9t8WkQDP
 +60E1R9Xz+SqlNiglw3FVH9d6FhV9rlfH2tRQyYESx4NNhqnNLSe4mzfnVx3xopqRU5fvWDxvEy
 XVBOAurGsAGmdOjskhTM8TeSjGEg0yppY9WN/FNrzLBhCFnMmAwoW6CdbO/0BQAVxXavu3pTJyE
 C99v4tvyLSXW60s/1gnCUlkxcef1JF9TLGeBqGhS17M5N+UtaJQ7xb3OBcZ13ls2LXmDoT8eL9I
 9mbSI4UKKSrzFIg==;
Feedback-ID: y4sh.dev:5:6:Cloudflare
Message-ID: <XQhJxjSD2DkaGEYWRKn6mt3vfwgDG8sPIcHy@y4sh.dev>
From: Yash <_@y4sh.dev>
Date: Tue, 15 Dec 2026 17:41:07 +0000
Subject: Re: [PATCH] drm/panfrost: fix kernel-doc of the shrinker init/fini
 functions
To: "Boris Brezillon" <boris.brezillon@collabora.com>,
 "Rob Herring" <robh@kernel.org>, "Steven Price" <steven.price@arm.com>,
 =?utf-8?b?QWRyacOhbiBMYXJ1bWJl?= <adrian.larumbe@collabora.com>
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 bobmcd@tuta.io
In-Reply-To: <20261203-fix-h2-panfrost-shrinker-doc-v1-1-7a54a0986f4b@tuta.io>
References: <20261203-fix-h2-panfrost-shrinker-doc-v1-1-7a54a0986f4b@tuta.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FROM_FMBLA_NEWDOM14,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this kernel-doc fix. Is it OK to go through
drm-misc-next, or should I rebase/resend?

(Writing from my other address; the patch was sent from bobmcd@tuta.io.)

Thanks,
Yashvardhan

