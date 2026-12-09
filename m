Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3B9606A681
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=jZVd2owy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6028010EC14;
	Wed,  9 Dec 2026 16:12:28 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8F87112419
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:12:21 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796832740; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:W5dd19xQbcKPe4B0lGf8L4bF3LK3
 RwTNXwMiXVCZbqSbKQ/jwyQDcp5DhmZPDys5tMnJtELa9VC9ewJsWrYHPhh4+YvZXxjoGwbZ8wC
 Ay8rJL7MV6Dh295dFIzCE8GSF8xEuNJjxmGbpfYb3l/SqshCh+aGnRrfFPHsssdXj0U90/Eh6de
 2ico13Vr5apnEbyC2S1QLtt8tvnhoqQDyfDe2eXlKuQ9d45D57Dx8x/wDK/e797SZpu0fwXbfJR
 1t5DkkkL0xhvRp6Q4gY6iTR6bFMB0MyRzHphiijhXfhnPX6Vwq+mSiZv6ll2zcCg+qXIjkvfcsI
 lHRZQ4NLec6wWw==;
Message-Instance: m=1; h=sha256: YPRsZkM6sM3ztx9wHLOPOGOE3uo0OKS3l6q4HFlmzvo=:
 b1xGi76Ef8OTVjCvu4LnYJLDqiYrrh66470cVE7hrtc=, sha512:
 6W6FOg2ro7Re6KwaUXLLuhxS1Ya7s4OlSeT3F9FCPVFs3PQ1SF2x2IavzJ4q2YhIeY38SE9lWi+t5may8lVK3Q==:
 670B+5S+nJT/1xzCMW9UcykMRKuaNBk3i6T/9aKx/iA11ZQR8CE2elVBJnLlOg66doRND3IJPg9LQ3atIEk4yQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796832740; x=1797437540; i=deller@gmx.de;
 bh=5t97TBkLj9/bB/iCCNVhMTkcufI/EcheufBdoktipLA=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=jZVd2owyM/XWunwYFk9ISTv4/U4Dbrf3OF6VvN+ugW45+aVAgETy0ZwkvVIe4wxU
 tecHZ8QCw5TaoeQsDfeuaGYrRen8QscRI74UTBxz712RhTIu3sdzoRqj28MmAmQmW
 FJrr2mth6sO5l+AmZxy0m72YaVm7IwjiGfNae4o7HpljHzegINbRE+JleQ6WBR3cW
 fYRZ6aUFOLIs5jjbQKgH6bcqddl2WNmfZJsveWiqH7WBnZZ/TaJpmkXP47Q2k1z2V
 W/nXPTxUyG78fopZPMT0RQtn2LmPwHVF/9NbDX5EBbJaPn1T+c97zeQPJb8weLK7B
 +hKCb+LVenBgnQ2lCw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MmDEg-1yJQSC0xyi-00ceJq; Wed, 09
 Dec 2026 17:12:20 +0100
Message-ID: <fd0e1af3-5a78-4eb6-b4dd-3d61fc627092@gmx.de>
Date: Wed, 9 Dec 2026 17:12:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] fbdev: udlfb: fix shadow buffer handling when the
 framebuffer grows
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
 Bernie Thompson <bernie@plugable.com>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>
References: <20261205175009.9119-1-25031212351@stu.xidian.edu.cn>
 <20261205175009.9119-2-25031212351@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261205175009.9119-2-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IJZwZa0+zS5QRaI9I2TaipwVCRZurUHLWX3zBnt+zrqu3eJc+23
 Uy2555X+jrUxf/hq1sFMGOR7SnSdkfXgqun5BWKbfbENxplkRaHngA63VH9eV6tnTjuutzX
 /hS5GmKypZ5f0eblSLp6wUtPOz9A0kK3/Prq4eCIgoGHw9+5nmGfgDiFQVVQ2s+XZNBuJg1
 SVN4j+ah8ajmyfoA+d6ow==
UI-OutboundReport: notjunk:1;M01:P0:+anD9RoN8FQ=;3V3a7OEbd1aJfijGXYXLLXRrb/c
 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
 DsEaEa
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 18:50, YuanZhe Liu wrote:
> dlfb_realloc_framebuffer() grows the virtual framebuffer when a larger
> video mode is set, but keeps the previous, smaller shadow buffer when
> shadowing is disabled at runtime or when the allocation of a new one
> fails. dlfb_render_hline() then compares lines of the larger
> framebuffer against that buffer and reads beyond its end.
>=20
> Replace the shadow buffer even when no new one could be allocated, and
> publish the framebuffers together with their line length under
> dlfb->render_mutex, which already serializes damage rendering. The
> replaced shadow buffer is only used by that rendering and can be freed
> directly afterwards.
>=20
> info->var can describe the new mode before dlfb_ops_set_par() installs
> the matching framebuffer, so also reject damage requests that do not fit
> the framebuffer that is installed right now.
>=20
> Fixes: 7433914efd58 ("udlfb: allow reallocating the framebuffer")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> ---
> Changes in v4:
>    - Publish the buffers and the line length under the existing
>      dlfb->render_mutex only; drop the local geometry snapshots.
>=20
> Changes in v3:
>    - Publish the new buffers under dlfb->render_mutex and free the
>      stale shadow buffer directly instead of deferring it.
>    - Validate damage requests against the installed framebuffer.
>=20
>   drivers/video/fbdev/udlfb.c | 44 ++++++++++++++++++++++++++++---------
>   1 file changed, 34 insertions(+), 10 deletions(-)
series applied.

Thanks!
Helge
