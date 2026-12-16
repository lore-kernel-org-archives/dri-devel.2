Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79121606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfkVseJu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEBEF10EE36;
	Wed, 16 Dec 2026 17:42:16 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91D9E10EE0C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:42:10 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1591665f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797442929; x=1798047729; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nzAaUhbLHLz1cFSUgZxoLusIVQrCtofBhz/GB1SvR+E=;
 b=MfkVseJus0aYhld1BDdLEXVYNMqJUIg0TG2b4xmFmBP/j+xuBIz7OTVEWO76qnDnTD
 xFBiUQ0j95eCgp7AtdFVy6iifTFMRnjdu4WZZFJU0U9eum60igpX9jHmGU1SXjgMg7tx
 ZRVHo3LHr6tXqpA8L+4wD444qUJUzt8GgvRH2NScSE878ShF8mSEi7+E578uEZ0AnSeT
 aBkxpIV0r3lGQjb0VcMz6On48+mUZi00k3iwf40UoZADVHs9XsbETtqbyTBYXfh1RPsn
 QnYORCHt3zVQh0M0zCvtoBg8tOMVyn8XUCXavCZcyndMQMyMN7leR1E9WOT08x4iTJNU
 f7hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797442929; x=1798047729;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nzAaUhbLHLz1cFSUgZxoLusIVQrCtofBhz/GB1SvR+E=;
 b=K7eCdzrVN0o/QLC1qwtiZIG1LUvzrMlgsrey4JeAT/S8HANdCOCB0ICpeDo8t9YU2I
 Gv1YMwt8QDa4b+0+06u21UOICQQ4XpEgKnlh2q19Yu1c0pAQAs/T4kWcyUxEvCjUON2v
 rT5afPlDu0lvtugZbRFOLuXRGOseixEd+9rUocOnQIwJTcQnKoKK8En1hOKMwBylqgxK
 ds6mOAne9ZSw+LKY9ZgyTzizfAsJrMtNZ8rIIGbZQAZnPLHr9puN2byvcIzLgfz9OjCs
 PuEPic6keneS5Lb9PT5ftFs4ekGm5X9psX4kBx6eKtQKdPeM0f7WQNtpG8tBZAVQSoX6
 cwuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG5LffpfiS+s/cV/JWXDpF8MBQK5nVmy/kMJvc4g9vQoXsV/dyNhd3xQndlJuoA5J+f7kPPMiEZN4E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGc/2ln0zi6JOJLw9Kw0bJxKFjrBQNdxwkBZIP4iedo7CO47mIK
 XSr1HYgIVqUteSWY7DcCj+LmRybAEP6pg8aKpiS9udKL23nFjfOtzNikACCIeIQPr3o=
X-Gm-Gg: AZFdTZcj/S4OixIeYbctGEZlV7qOjcRmxnKPGu7cFIlzXoQBeqOQ/Rv+K9RuUA8ddDD
 qCelasfuRTIiN2PjG6SBH/azZpHcO/66kP6QFtyvAxn/uG0/33yzKz484hhxkDnR7g0sS5lJKnP
 GIklUttvN6rFDGYOlMG5GTVKT+DLSPceh90bJv0DK81u6ye8czoTgGsRiI1V1tmJe1520/nmJUk
 5OBOYKGoQFOyWsSmb9/xOtANwp+TG9hUlsblxLkZGlF/zQ1R6YfLNIca51wEfBiqnS+hpvs08Ts
 uXEDoNlZDMA0KiBLC+cr0n4vePSfWC/p1O2oaZIMkzRsSHe7DBkXjEPN+eXpv2HPWye0DfoU529
 iKO2N1CNvpvERjqjvg0ASsiqEMK5FX1FxUPnTJVcOhAm08pj2At6Z2VRXX6ynpBgzxZQ2tEymE+
 sTZPbcBufrzS1fRe7hu9ishrWEciT2VZezt0uEfsKHrKbSeHZiwpIzCF+ini7V74hQpSSAeoSMh
 2REHEj4Htq41o4vyp75loh6zmsKV3FJDD2lCF6DtIa7d+wfE63dlpkRcpXY476pQDG7KrvO+Yw5
 rONzSW3w8GCPWnKDLr/z8fizQmhgACBIwYT4HdPM+eLhGE5JIsCtajXflUUCutfIdqhuLTwzcvH
 QmwA4Qv54u/zkcNJHTNX5BkVVajNaRbGnWoBKpd0nEnpf7HuK0egghN8=
X-Received: by 2002:a05:600c:4f4e:b0:4bd:9a08:f536 with SMTP id
 5b1f17b1804b1-4bd9a08f682mr794625e9.19.1797442928633; 
 Wed, 16 Dec 2026 09:42:08 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6c73sm7252293f8f.53.2026.12.16.09.42.07
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 09:42:08 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 2/2] drm/nouveau: don't wait for buffer idle on every
 move
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214-nouveau-bo-wait-v3-2-39e8b98f0272@redhat.com>
Date: Wed, 16 Dec 2026 21:41:55 +0400
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <E56285C0-D2FE-4873-AD14-6E27ADDB6500@gmail.com>
References: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
 <20261214-nouveau-bo-wait-v3-2-39e8b98f0272@redhat.com>
To: airlied@redhat.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com =
<mailto:mohamedahmedegypt2001@gmail.com>>

> On 14 Dec 2026, at 7:34=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> When bo waits were moved into drivers, nouveau took the big hammer
> approach and waited on every move.
>=20
> Null moves and moves from system placement need no wait: they don't
> access the buffer contents, and can't race an async VM_BIND map job,
> which validates the buffer out of system placement first.
>=20
> This keeps waits in the software copy paths, and also other moves
> still need them for bookkeeping reservations due to async VM_BIND.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_bo.c | 21 +++++++++++++++++----
> 1 file changed, 17 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c =
b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index e34c7ad1d629..11f197c655ed 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1161,6 +1161,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, =
bool evict,
> struct nouveau_drm_tile *new_tile =3D NULL;
> int ret =3D 0;
>=20
> + /* Null moves and moves from system placement need no idle wait:
> + * they don't access the buffer contents (the software copy fallback
> + * waits for that) and can't race a VM_BIND map job, which always
> + * validates the buffer out of system placement first.
> + */
> + if (old_reg && old_reg->mem_type !=3D TTM_PL_SYSTEM) {
> + ret =3D ttm_bo_wait_ctx(bo, ctx);
> + if (ret)
> + return ret;
> + }
> +
> if (new_reg->mem_type =3D=3D TTM_PL_TT) {
> ret =3D nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
> if (ret)
> @@ -1169,9 +1180,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, =
bool evict,
>=20
> drm_gpuvm_bo_gem_evict(obj, evict);
> nouveau_bo_move_ntfy(bo, new_reg);
> - ret =3D ttm_bo_wait_ctx(bo, ctx);
> - if (ret)
> - goto out_ntfy;
>=20
> if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
> ret =3D nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> @@ -1218,7 +1226,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, =
bool evict,
> ret =3D -ENODEV;
>=20
> if (ret) {
> - /* Fallback to software copy. */
> + /* Fallback to software copy, which requires the bo idle;
> + * the wait above is skipped for moves from system memory.
> + */
> + ret =3D ttm_bo_wait_ctx(bo, ctx);
> + if (ret)
> + goto out;
> ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);
> }
>=20
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

