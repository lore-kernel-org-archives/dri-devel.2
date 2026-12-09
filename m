Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9419606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uUCVm6v8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3433510E44C;
	Wed,  9 Dec 2026 16:19:25 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADAD810E44C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:19:18 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796833157; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:geik6TydWaca45mU9VzMqWI44kbo
 qXcFeU6MijwseMHlKo7UJ8rvPTuZzjto0Zlyo24k3xVQDcjFXWoa/CWbmgSzlKkCzuouoDOzVvF
 33sPQjF1SBCfrNTYT2/MF6YAPpIRcvTGsL1qoByAHlEkprzLpzGiiu9XIuF1xwloD6jnHwhWuo9
 M7XMpincbbQfC3++QisTCaGuCcO1TqI8xOvtvzmeiervhReu8sKwW+XtMfDy0rm9OSXvoWfovY3
 ZKnrMDjI6DfNrtDcEQ5H/VnVo5RcHV1Embt9OIVVgvhuE9Oo2V8L2Qo82k8pl6s27bN1XsuAHQm
 aSI0zM0U7ZlDcg==;
Message-Instance: m=1; h=sha256: /A0a2mXusUQWxDu3IjQsHOTGhQQJ5O3a1xhVDEYbcp0=:
 +Qdu6e+DvLhCeKbyLRe4RwClf4n0hF6rajitInuWG6M=, sha512:
 i6vX9tOqI9sL+MIXqt5WFaHrpqxpEFGd7Wt1jWPoqDFmlOSqYMFf/MCJ2k3Ust7o/zF6SDbHv/OWzBxRJwS3GQ==:
 8VaYzl2n2+noWPXuDv3fCvoRyKIezo5u/EPAMw8oZNlWw1XrwbsYXKFRS+sY7C+qZxdxRIux4KAd3Os5XJ+W0w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796833150; x=1797437950; i=deller@gmx.de;
 bh=+Qdu6e+DvLhCeKbyLRe4RwClf4n0hF6rajitInuWG6M=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=uUCVm6v8M483UEDHJzcdhQIUjrx2YWeHs3FrfRaDq63+w3MzIAKyt4U82kIX5psR
 p5fANHb1MNJztoBCHK3WRdlEa/wq8gYogqK6gMG6aNHOWjleyH6QRGF8g45OZIE5o
 wOQfB9Ofpc+5BBH7gI/vqS/fktuCqzSZ4+GniwiMu3k3CSrcP4i9tx3vSUrtKA6qq
 pSyLQVUJGq93SbQFn1YcAFe4/dBpkistolNMbEumNwrs8cxOjDGPyVLax7liuaWH/
 zO97zG2q9WgmQ4tlXSiYiLvGLF2OxR8VcCas6OUOwpzbdJ4yb9RtoulFIFLxdBlPw
 ZlFJFLuveFu6/An4Mw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MNbkv-1xmVJ0359n-00WYIU; Wed, 09
 Dec 2026 17:19:10 +0100
Message-ID: <4d8ac413-8401-4d7d-8f4c-32438964de2e@gmx.de>
Date: Wed, 9 Dec 2026 17:19:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: udlfb: Hold info->lock when edid_store() sets the
 mode
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 Bernie Thompson <bernie@plugable.com>
Cc: Xiang Mei <xmei5@asu.edu>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261204185136.1688369-1-praneethb2002@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261204185136.1688369-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/7ImQlaey7rlr021jcNaipQ4/lBSPDOrrwk76ZfUO33w/3iQhYX
 mNcSKZfr83vgyDUb8HfDNgGBVZv9WTeGPS+i3rw4OSgZ4cXI4Kk68+eA8+UdmOKVzaP5uaQ
 V18ARrLSnS7cRfQBCLOoXfJsRE7xSfu27kICGWJ8Vzsb0DbooTWPDM4s3rMKxD6jmEE5fim
 aPqmK3z9Km0aVssY7unlA==
UI-OutboundReport: notjunk:1;M01:P0:7tujGJqIr3s=;aarEEI44LWK9vcXVscuMkrdX0cj
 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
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 19:51, Praneeth Balasubramanian wrote:
> edid_store() calls dlfb_setup_modes(), which takes info->lock and drops
> it before it returns, and then calls dlfb_ops_set_par() with no lock
> held. Since commit 7433914efd58 ("udlfb: allow reallocating the
> framebuffer"), dlfb_ops_set_par() calls dlfb_realloc_framebuffer(), whos=
e
> comment says "Assumes &info->lock held by caller". The fbdev core holds
> info->lock when it calls ->fb_set_par(), for example for
> FBIOPUT_VSCREENINFO.
>=20
> The edid attribute has mode 0666. Two writes to it at the same time go
> through dlfb_setup_modes() one after the other, but then call
> dlfb_ops_set_par() at the same time. dlfb_setup_modes() refuses to run
> while the device is open, but a process can open /dev/fbN after that
> check and race FBIOPUT_VSCREENINFO with the write in the same way. Eithe=
r
> way dlfb_realloc_framebuffer() runs twice at once. Both runs can queue
> the same old buffer on dlfb->deferred_free, which is then vfree()d twice
> when the device goes away, and the unlocked list_add() can corrupt that
> list. The stores to info->screen_buffer and info->fix.smem_len can also
> interleave, so the green screen fill in dlfb_ops_set_par() and later
> writes to /dev/fbN can use the length of one buffer with the other,
> smaller one.
>=20
> Take info->lock around dlfb_ops_set_par() in edid_store(), as the fbdev
> core does.
>=20
> The missing lock was found by a static check that turns the locking rule
> in a function's comment into a Clang context-analysis requirement on its
> callers. The sashiko review of an earlier udlfb fix also points it out.
>=20
> Link: https://lore.kernel.org/all/20260912212923.016901F000FF@smtp.kerne=
l.org/
> Fixes: 7433914efd58 ("udlfb: allow reallocating the framebuffer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
applied.

Thanks!
Helge
