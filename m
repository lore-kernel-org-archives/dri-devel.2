Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B526606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Iz0SmXRU;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=djrzXSzi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B578112D4D;
	Fri,  4 Dec 2026 08:00:06 +0000 (UTC)
X-Greylist: delayed 384 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 01:30:52 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3A7B10EBA7
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 01:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796347852;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=Iz0SmXRUzj2rtu+qQVFXLsGQKwv9diJT4ju7thvFlNN4M/wUC/avlf/QfX3gl4LozNcTH6CV9
 gm7eQXsRgY3QTT6InBiZByIrNLPSW9mLWyqlkFs/2owx0PeRbOm++Klq1tF7vNrhC1OlHMB3w9Y
 xf6zFiyb9ckLSUuz07Y46sI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796347852;
 bh=QFMvWljRebbbIkw3x2be5z+WMKyVVDuSsP9wdZ5lMgg=;
 b=djrzXSzipEiiBUJsPQPkN8JMXOpJ7aySY7H+BS2v3b0rULzf4wQF3O805FBj9dQGff/a/q/8D
 jLZyMVJlF/zdwqzSCAkuZCLAADVsXo5a3iLjCXNIIqpuGISufgjQU7ESrjhScCK9OtRTYIwwZBf
 2hJneDOxDeo+FI3dSkIXa5Q=
CFBL-Feedback-ID: 6b121642d6840ded548fba92:8b94c71cb29da36226994f08e1081ee2
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b121642d6840ded548fba92
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <333d391a5633f5b2e0d6b616c825a41d1fd65ac9.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/iccsense: Free temporary BIOS rail table
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Haoxiang Li <haoxiang_li2024@163.com>, dakr@kernel.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, martin.peres@free.fr,
 nouveau@karolherbst.de
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 20:24:17 -0500
In-Reply-To: <20261119041556.2837468-1-haoxiang_li2024@163.com>
References: <20261119041556.2837468-1-haoxiang_li2024@163.com>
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

On Thu, 2026-11-19 at 12:15 +0800, Haoxiang Li wrote:
> nvbios_iccsense_parse() allocates stbl.rail, but=C2=A0 never releases it,
> leaking the allocation both on successful initialization and when
> allocating a runtime rail fails.
>=20
> The sensor and runtime rail objects store copies of the parsed
> fields, so the temporary table is not owned or freed by the
> subdevice destructor.
>=20
> Free stbl.rail after processing the entries and before returning
> on runtime rail allocation failure.
>=20
> Fixes: b71c0892631a ("drm/nouveau/iccsense: implement for ina209,
> ina219 and ina3221")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c | 5 ++++-
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> index 3ccdbbe2fad0..85fd891442e4 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c
> @@ -280,8 +280,10 @@ nvkm_iccsense_oneinit(struct nvkm_subdev
> *subdev)
> =C2=A0			}
> =C2=A0
> =C2=A0			rail =3D kmalloc_obj(*rail);
> -			if (!rail)
> +			if (!rail) {
> +				kfree(stbl.rail);
> =C2=A0				return -ENOMEM;
> +			}
> =C2=A0
> =C2=A0			rail->read =3D read;
> =C2=A0			rail->sensor =3D sensor;
> @@ -291,6 +293,7 @@ nvkm_iccsense_oneinit(struct nvkm_subdev *subdev)
> =C2=A0			list_add_tail(&rail->head, &iccsense-
> >rails);
> =C2=A0		}
> =C2=A0	}
> +	kfree(stbl.rail);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
