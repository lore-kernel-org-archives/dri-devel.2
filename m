Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D5D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=JQZNsvzP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=PThB7v5b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC46C112554;
	Wed, 16 Dec 2026 08:34:38 +0000 (UTC)
Received: from bg-bga.cloudflare-smtp.org (bg-bga.cloudflare-smtp.org
 [104.30.16.160])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90A5910E2F3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:53:02 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797357182; d=y4sh.dev; mf=PGJvdW5jZXNAY2Yt
 Ym91bmNlLnk0c2guZGV2Pg==; rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=cf-bounce:rsa-sha256:BOLcDDLNDTYT4LOxfxSPdDrRF4YugqwT/Cu4cUpdHW/xZEI3
 dLzmceYGB1Q2rdGY4kL/7Juua0waWjJEIPbSrpZqeg0SP08n+hCslgTC2z0c99lRjpMX1kx7
 UC8BvuQUWHVgoNRb1owOeCBEm750awLDrfkkVuIW78ZlsMoSif+jdjsAQ6IoIp3lqEax0Qvr
 9nGp9ly3L+2jSN4nJIcRoP8HDxrP9IHxmsMoZWlolEk52Sky9vRWS02uIAzUFOnDldmZEvfz
 L1/V58kixTW6xAwVHcQwyBYSL0VuFKaLmpYQsdT5JYXfy5rPT1WRdlVb8NzmUTRQm1wo0H6K
 QoYwAA==;
Message-Instance: m=1; h=sha256:Q+4vF49fypJshI9Q8FCbOp6YEskvKMOqhvmD7WV8
 zNk=:WPeUjo0zrlfiIuB+TgZT6ty+jEhNV7JivRldX+Kzcv4=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=y4sh.dev; c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357182; x=1797961982; bh=
 WPeUjo0zrlfiIuB+TgZT6ty+jEhNV7JivRldX+Kzcv4=; b=JQZNsvzPBYc+daHDNlNIlE+hdJo
 05YkG24hcTDQrdTzGH4r55N7LSdwlU3xJv59QIvPlAy2zj8uDhz+2X4/hhd2Cn2gmLZE4wVDfFT
 PupYTyBrQx1k+fnU8cIyYsTmo53tViQ9FujgYiAm3GpZTt61kJiNZEVL6IJChRNzUxlweWyTaT2
 oLli5E9Xoewb7XLzhqeOac9ZTolzE3+a2AANPBsNwN5BWs1iJLJ9w7m/4ULPC86/6//8Cb9IwpN
 y50Xas6rYjdEpYDDmKZNoUzX4Czq4yrO2J4TGP8I7rBaDm80HjMCCubpEVS84GkfA3MoSBISjfN
 GVkG7SSijAo93xw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org;
 c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357182; x=1797961982; bh=
 WPeUjo0zrlfiIuB+TgZT6ty+jEhNV7JivRldX+Kzcv4=; b=PThB7v5bd6aFAX36Yk9+SzHl93Q
 R0eeF8UkBS+rB2+92jGrkWSncQARnHv1NLvvH+uKGb/jcA6tkIpmKZSPKLChrM1eyEgUjLXJBAt
 mIXQUr+Noy7cKlLjNzZuG0AsNy6QFzaT1c2gjGAunMpX5A1NPewYtOmTgWnvWaAfZU6zcA9Utlr
 oxrGRGHQ34MYfgHHyq79ce8XLquhum0cUGj7SIcZNsZzwfKFsErVuAnQo4fp+2UJI4xjH8HJEFQ
 InKpHkuW6yllrCxvu2ufKb0DRyMpPRHwxEJgbLqxGnRRCzodrn8KPsgFaOMro21077UZotGAV6d
 2PhdlatUQkc35gw==;
Feedback-ID: y4sh.dev:5:6:Cloudflare
Message-ID: <ns8WSTN8FLtIa8UMsK04kyTiYyQdWTDHv9UM@y4sh.dev>
From: Yash <_@y4sh.dev>
Date: Tue, 15 Dec 2026 17:41:32 +0000
Subject: Re: [PATCH] drm/amd/ras: fix heap overflow when appending bad page
 records
To: "Alex Deucher" <alexander.deucher@amd.com>,
 "YiPeng Chai" <YiPeng.Chai@amd.com>, "Tao Zhou" <tao.zhou1@amd.com>
Cc: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, bobmcd@tuta.io
In-Reply-To: <20261203-fix-u2-amdgpu-ras-umc-overflow-v1-1-ca3149ac7f69@tuta.io>
References: <20261203-fix-u2-amdgpu-ras-umc-overflow-v1-1-ca3149ac7f69@tuta.io>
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

Gentle ping on this fix for a heap overflow in the RAS bad page
append path. Any comments, or can it be picked up?

(Writing from my other address; the patch was sent from bobmcd@tuta.io.)

Thanks,
Yashvardhan

