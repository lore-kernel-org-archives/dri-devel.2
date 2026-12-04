Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A6D606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=fUupR63I;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=pQzXBEt+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59051112D34;
	Fri,  4 Dec 2026 07:59:59 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1089D10EA8E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796351868;
 bh=vrk9i7MDlSfmIU6WRtHnBJ61NS/nmDoSMiBBcTrJgQw=;
 b=fUupR63ILKBYhFBR+SKhFZDF64yekwVKTi1eqdlmnM6F+xPxL5dKyaKq5+HlCS369L/B0uJ1Z
 l4UIKpGQQ96I+ika5gSiHkUNzPWlARZ+Ai7XXj85gVxx7+XpfC2He3I+gn9Aqo/qEYh/mb/oNnz
 Jrok1vTZlMt6bQTYzYr15wY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796351868;
 bh=vrk9i7MDlSfmIU6WRtHnBJ61NS/nmDoSMiBBcTrJgQw=;
 b=pQzXBEt+1Rp21paOei8GNyxftmiiFK92nLCdvb89XBK9vr6RJpQKTDAgqEi2qb/LAO01LONEK
 Pwik0PEW/THX2Fk8Rznsf1dPqE96KGS5RsLRLC6xypK4kgvSgP9Rk6o13m2JVzqX/l9n+cPFGT5
 7y+5t3jLVZfNVbLv0NT1yAc=
CFBL-Feedback-ID: 6b12277bd6840ded548fe9cf:91f430839a31b80ab0a6f5ec91fa09c9
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b12277bd6840ded548fe9cf
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <e56926b90b6deb4de4b507cce463e68182999ee5.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/gsp: Set the registry value length before
 copying it
From: Lyude Paul <lyude.paul@maintainer.cc>
To: arina.kharlamova@mbzuai.ac.ae, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>, Kees Cook
 <kees@kernel.org>, "Gustavo A. R. Silva"	 <gustavoars@kernel.org>, Timur
 Tabi <ttabi@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-hardening@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 03 Dec 2026 21:37:46 -0500
In-Reply-To: <20261129-s2p-c18-v1-1-d4809e8f064b@mbzuai.ac.ae>
References: <20261129-s2p-c18-v1-1-d4809e8f064b@mbzuai.ac.ae>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in a moment

On Sun, 2026-11-29 at 11:27 +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> binary[] in struct registry_list_entry is annotated
> __counted_by(vlen),
> but add_registry() copies the value into it before vlen is set, and
> the
> entry comes from kmalloc(). With FORTIFY_SOURCE and a compiler that
> supports counted_by, the memcpy() is checked against an uninitialized
> length and can trigger a fortify panic for string entries given with
> NVreg_RegistryDwords.
>=20
> Set vlen right after the allocation.
>=20
> Fixes: b58a0bc904ff ("nouveau: add command-line GSP-RM registry
> support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API
> specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> index fe590a045d70..e10e41879639 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> @@ -426,6 +426,8 @@ static int add_registry(struct nvkm_gsp *gsp,
> const char *key,
> =C2=A0	if (!reg)
> =C2=A0		return -ENOMEM;
> =C2=A0
> +	reg->vlen =3D length;
> +
> =C2=A0	switch (type) {
> =C2=A0	case REGISTRY_TABLE_ENTRY_TYPE_DWORD:
> =C2=A0		reg->dword =3D *(const u32 *)(data);
> @@ -443,7 +445,6 @@ static int add_registry(struct nvkm_gsp *gsp,
> const char *key,
> =C2=A0
> =C2=A0	memcpy(reg->key, key, nlen);
> =C2=A0	reg->klen =3D nlen;
> -	reg->vlen =3D length;
> =C2=A0	reg->type =3D type;
> =C2=A0
> =C2=A0	list_add_tail(&reg->head, &gsp->registry_list);
>=20
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-c18-0874cdd482b1
>=20
> Best regards,
> --=C2=A0=20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
