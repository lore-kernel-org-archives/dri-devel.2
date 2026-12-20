Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC10606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=pTBviRJU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0250210E1BD;
	Sun, 20 Dec 2026 12:05:33 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55B8910E1BD
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:05:26 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797768324; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:LRkJCzTRPsTAU96ujbHOWOWTjtm4
 hkzhE9vbQ8zNudCppk2FlKeRfCXUuzvdJFKjvyT2K4kqG0wogqzfFWL4yKhmN5SYhNmc5UbVwYt
 PBI8JFvvU1aOGe8zDyhd+8+kiGmq8MnSeFwMYEh9y7G4C5vDhfUr7goNO67jmdwcuFTnVTtYoo0
 qllTXMQG0s+duo94X/AbJs6A94/85hUdFEoiBbQZkJqx4wZBgvyVByHf3t+cB42dGzE6yhf27yZ
 78/jsauG+0WpQVtAOGBtQ1rTHXcl8XENH0RGxfpQVAI9VDyBjRDU0kQqCYgHBSHO6wFdiZhNmnA
 3cv9TEunWzq/nA==;
Message-Instance: m=1; h=sha256: 3IFAk2LalfsNbemE2ebOWE9g2Lu6a3sT0PwPbQETc2s=:
 SaKqz3aCvwIN6xFPzTkmv3P3j0Z4818tIA+Eik+gWDw=, sha512:
 Y+M290PQOGpfwo1IxpxmJP4ay9ChO5DNs0JOldWWA992QdtyUyTdUa78vv3DqW/QbuyQ/lxzEVNJfqWCfDLXOQ==:
 10Y/MJ+MUUJGh91P0Nuf+kuKNZHieUcNbVIccx9Or0Wl3fIInR8WgELD06PR9uUpW2NdWbiTqRBGGMgR4GZjEA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797768322; x=1798373122; i=deller@gmx.de;
 bh=/wqR8DoaGUlTPV1qfyPZsR1ZkraAYiuP6rL1Uz4Kx3o=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=pTBviRJUDCFm27yMunstSgu0btYpdxaY2vrDS+dneRZPCq3HWHwfG+i2GnzDqcqn
 afhWBZO9KqTN59duZ4gIGK1eH7f1AlWeMUMyw3aZ6+aOt7cHUAWP74iYCsg6BX5PN
 GCNwcDfhOWRQzGlggRojrrJeALG4Obus673h1LIxSyqXS50Tws2DfQQOTmtfWKkbf
 7PguRtWE1+xKQiX+rSs4OCBXqh+9G1/Y8GTVYFHnyHs2hwepq4mJfb3D6AivKkcFW
 Kq2aN6FQKlZM8xkFNlz+JOQQVMBwg6dj3EvWZBVhVoW39qu0iZ3Iyfx8sSgTwXRp3
 +8TIjzxM+ZIUur6YEA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mr9Bk-1y8JMq1L1i-00fEZS; Sun, 20
 Dec 2026 13:05:22 +0100
Message-ID: <5a5711ab-4aed-474b-9e97-7b3fa1de2682@gmx.de>
Date: Sun, 20 Dec 2026 13:05:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] fbdev: pvr2fb: Parse boot options without copying them
To: Ilyas Mallah <github@ilyasm.dev>, linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
References: <20261220104115.7415-1-github@ilyasm.dev>
 <20261220104115.7415-3-github@ilyasm.dev>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220104115.7415-3-github@ilyasm.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GGyE7Iu+bviFAu/cfG1tP3IXmsdSXjvm5Pwu3xCOYtWCz1Qd5FQ
 OlSl/UCLONWQCdzGaoGuqhiUv8LYW7uG/nKqcs8IDMmvKdKOHjtsz69wZn3YuaV+3j105Vx
 Lr0vrQDdCb2TPllx+OlxyKJ3CIa9mpQYP43d3jnuCUysjbNDFSzVl/ni3tCyXNauBJyZp84
 kXsG1qBxYvQFjcYloANVA==
UI-OutboundReport: notjunk:1;M01:P0:JBUgk2ORq3I=;zl7wZGgjhFzxkVkW8QwVgJGDU93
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 11:41, Ilyas Mallah wrote:
> The cable and output arguments point into the option string tokenized
> by strsep(). Keep those pointers until the final lookups to remove the
> two strcpy() calls and their stack buffers. Preserve the last argument
> for each option and skip empty arguments as before.
>=20
> Link: https://docs.kernel.org/process/deprecated.html#strcpy
> Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
> ---
>   drivers/video/fbdev/pvr2fb.c | 10 ++++------
>   1 file changed, 4 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
> index 2949022bb9..3e2c53990b 100644
> --- a/drivers/video/fbdev/pvr2fb.c
> +++ b/drivers/video/fbdev/pvr2fb.c
> @@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
>   #ifndef MODULE
>   static int __init pvr2fb_setup(char *options)
>   {
> +	const char *cable_arg =3D "";
> +	const char *output_arg =3D "";
>   	char *this_opt;
> -	char cable_arg[80];
> -	char output_arg[80];
>  =20
>   	if (!options || !*options)
>   		return 0;
>  =20
> -	cable_arg[0] =3D output_arg[0] =3D 0;
> -
>   	while ((this_opt =3D strsep(&options, ","))) {
>   		if (!*this_opt)
>   			continue;
>   		if (!strcmp(this_opt, "inverse")) {
>   			fb_invert_cmaps();
>   		} else if (!strncmp(this_opt, "cable:", 6)) {
> -			strcpy(cable_arg, this_opt + 6);
> +			cable_arg =3D this_opt + 6;

why not strscpy() ?

    		} else if (!strncmp(this_opt, "output:", 7)) {
> -			strcpy(output_arg, this_opt + 7);
> +			output_arg =3D this_opt + 7;
>   		} else if (!strncmp(this_opt, "nopan", 5)) {
>   			nopan =3D 1;
>   		} else if (!strncmp(this_opt, "nowrap", 6)) {

