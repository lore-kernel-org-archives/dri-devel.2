Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C82A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=dDjTa0+z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=BOGPX3/F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFE6F112544;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from bg-bhf.cloudflare-smtp.org (bg-bhf.cloudflare-smtp.org
 [104.30.16.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 978B410E1E1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:53:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797357181; d=y4sh.dev; mf=PGJvdW5jZXNAY2Yt
 Ym91bmNlLnk0c2guZGV2Pg==; rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=cf-bounce:rsa-sha256:eIkyPOWfYoCvjcs1xQAaOQ79SRw73bTz3h7SMxENlfTrRuPJ
 SOYi9m7tA/j/962rWKNJR2psA1jjDfVI2CH55s4AIdPzTZ5+0QIFTA3uzbVTO7A7BS7AxyIU
 uIQNZFlr8GGSWZgzrp9IM+FhfjHesNX8FkBVMppW0zqXEosgdM59aOesVdCYAy+eZnd45D67
 lc+1/HQFZJTbPuBbDaUYYapDdt6Sl4L1Oa5xudpZscEzn0IpJhul+gxOjgH0f1bGoD2zNcpq
 oYITkRKoQdaOYS0SYUCDII1kHG9nW6o/y9N9rlzBwQt/a4RXfcJaIr/u7SL51sahpdk1pLMe
 /5yI2A==;
Message-Instance: m=1; h=sha256:rb4SzgBUewiiATlmTdZyEIdJh/XXvU6W7qP4Esu4
 Ypk=:h6T0vbGENQ4roiGNsSMuxvP0IQIDou7+k8SocCuJVoA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=y4sh.dev; c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357181; x=1797961981; bh=
 h6T0vbGENQ4roiGNsSMuxvP0IQIDou7+k8SocCuJVoA=; b=dDjTa0+z+SFuA8y7CpnI8quFqsB
 iyvpq8DFukgrW/QgOekiB6RQpHyCoCeP2cBY/HUj2gzmfdIUoqOao4OLLly/kF1JcoqmXRwM/Wb
 T6lonY+AZK6HdQ4BX/+dkInbHKNKnvZHTuGZblYVDtE8gsR887P8TxWFW3g/TVTAByRzGAbGDE+
 5i6chG0bqEL39K8FKHlvWPJz2XPDqbmSn4eoPiGL8zWAxRK4DVrLqTYidO6FMACEWuvgTC7fWd2
 RokLk/2KZhmZD7G/uTkzM6zyvZyVdSPlQ0408R/yoc+UBh/d6F6qVZz/8p3o86iG8zPRe5iHFWi
 5AXmwSpSvG0BBoQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org;
 c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357181; x=1797961981; bh=
 h6T0vbGENQ4roiGNsSMuxvP0IQIDou7+k8SocCuJVoA=; b=BOGPX3/FzOTYOLp/G6fCvJCkMpK
 88mt9b9soM1UHrRK7CVneb1R1WvxJcnhG7lLCMqh1squyQoKZU/Cm/CZwiGA4xwzAt5uAjStIEe
 B1BqIJA2H9YEaemjvsNqcDPTS3okJv3coFNArd670TlswhW86CMWewdwVzYfyCI3AJJfXg5/yCN
 9hXyA/YAJFFIPU3riFtQR03rlK8lRTNg5KUMIS0rHGLMSq3Kmeww41+EOkETHwMuW17uJPq2ds6
 LqSwlGGTZhPbatNwRH4IdDHLsYK/zs1ObD5kDh6BTLP6qQNMWCVI7WjP5cvMlzTMTZXiJCB0H5A
 IYuEqyPFWomZODg==;
Feedback-ID: y4sh.dev:5:6:Cloudflare
Message-ID: <HFxE3Ud5oJxwrIfe03pGXt7frmHt5qGcPurz@y4sh.dev>
From: Yash <_@y4sh.dev>
Date: Tue, 15 Dec 2026 17:41:41 +0000
Subject: Re: [PATCH v2 1/2] drm/amdgpu: unmap exported NPA ranges even if
 the importer is gone
To: "Alex Deucher" <alexander.deucher@amd.com>,
 "Mukul Joshi" <mukul.joshi@amd.com>, "Felix
 Kuehling" <felix.kuehling@amd.com>,
 "Harish Kasiviswanathan" <Harish.Kasiviswanathan@amd.com>
Cc: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, bobmcd@tuta.io
In-Reply-To: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
References: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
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

Gentle ping on this 2-patch series. Happy to rework it if the
approach isn't right.

(Writing from my other address; the patch was sent from bobmcd@tuta.io.)

Thanks,
Yashvardhan

