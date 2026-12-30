Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D57606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XYyKtMGw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C11010E68F;
	Wed, 30 Dec 2026 14:56:52 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E657B10E68F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:56:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C99F9C18147
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:56:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 78B48604C9;
 Wed, 30 Dec 2026 14:56:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BBCB111550051; Wed, 30 Dec 2026 15:56:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798642599; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=9H/NOb+gm1vHg5X+ZKl2+MI6SuqwPQN9L25v324pdhc=;
 b=XYyKtMGwK9RyP7aEl3rnFrFpYC8D4bLVxnh+poKpA7LzMOvBV6T+tHt0/OkU4CdSbHyNCo
 QMBO63z6G1Kz8EW8nxejw8WNAl9INEK5Lf2v3hAeyHdfr8RkGkmOvZSqW5aJX0uAtnF97v
 tm1poPOrbWP8PhF/5jfSbQT5KafPVAvbVvlLUQdvo+IBO11+Ngu9x0z5onLOAk9wKj41vg
 TyMWMdX9b7O+zU86JNbyksiQtmq4sNo+xqld9BMXI0hJFeTICKhlyPb7CBpo21+ydmmC0M
 K8O3Rq13ntmZVirnZVJUO12XtZA/eKlFlkBhi1F+kJSu3etM9OaO5EnWuYe2PQ==
Message-ID: <290555a5-a0e4-45e5-aa61-597f2eb75baa@bootlin.com>
Date: Wed, 30 Dec 2026 15:56:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: Skip pre_blend_color_transform when pipeline is
 all bypassed
To: sashiko-reviews@lists.linux.dev, oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
References: <20260909021028.105837-1-oushixiong1025@163.com>
 <20260909021913.30B371F00A3A@smtp.kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20260909021913.30B371F00A3A@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 09/09/2026 à 04:19, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> 
> Pre-existing issues:
> - [High] VKMS composer accesses global colorop->state directly without shadowing it during atomic commit, leading to a data race and potential Use-After-Free.

Pre-existing issue, the patch don't introduce more problem.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
