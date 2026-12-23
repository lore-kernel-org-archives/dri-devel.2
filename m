Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2AB606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jXcHM+tW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B54C10E69B;
	Wed, 23 Dec 2026 13:14:24 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 462DE10E69B
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 13:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798031655;
 bh=X+UE3PtYf/AoYhxJqEnwMGjwdSvGMSIHtRSptnc0hv0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=jXcHM+tWpBpXOlr1ApfFcHHtqoI3opSyRzNuGKU5/fUVH+uiiuLreSzDc+pzj3DrX
 EbKMkXhNWuq44MXZJk1U6SIIXTt95rk3OH2JsXGgxRQ+27UULf+DFDCRKYf3GkfW/p
 J3hSiOooq5GioVbewA9W6AEDQS3EwdHGGcCDOpsw+m1yRVmzKK4iSNgkDEn/FjuYce
 onxavU0KaYIgTQaJTutnlOlmYDnJtpUb5/r5awOPY+bWtAVGNoJpes6laVbLs5BFYi
 MLBSSyVoQpTLkNkTjsRR2RRipesIQ1JOjGWD7+nXzdI5j3f8UjsUzvRnRDG8rndidX
 +5Xncl19RxZsQ==
Received: from [100.64.0.157] (unknown [100.64.0.157])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: vignesh)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6431C17E049E;
 Wed, 23 Dec 2026 14:14:14 +0100 (CET)
Message-ID: <02c042d4-cce4-43cd-94c8-ef783713fb2e@collabora.com>
Date: Wed, 23 Dec 2026 18:44:11 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: drm/ci: vkms kms_writeback xfails come from the pinned IGT version
To: Sidharth Saha <ssaha2000@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Helen Koike <helen.fornazier@gmail.com>
Cc: Melissa Wen <melissa.srw@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>, Aditya Tipre
 <tipreaditya@gmail.com>, Maxime Ripard <mripard@kernel.org>,
 dri-devel@lists.freedesktop.org
References: <bd5b2be4-a96d-475b-a9b7-374f5c930647@gmail.com>
Content-Language: en-US
From: Vignesh Raman <vignesh.raman@collabora.com>
In-Reply-To: <bd5b2be4-a96d-475b-a9b7-374f5c930647@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidharth,

On 19/12/26 03:33, Sidharth Saha wrote:

> 
> So I think moving IGT_VERSION past b2225ee9a would let the other five
> entries go. Is an IGT uprev already planned? I'm happy to send the xfail
> update once it lands, but I can't run the full CI pipeline myself to
> regenerate the expectations for the other drivers.

Yes, there is IGT uprev to v2.7 planned and I will post the patch in Jan.

Regards,
Vignesh

> 
> I used an AI assistant (Claude Code) to help investigate these failures
> and write the test scripts; the test results above are from my own runs.
> 
> Thanks,
> Sidharth Saha

