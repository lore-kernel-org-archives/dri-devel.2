Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7B1606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrt2T711;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HezphQGk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9781810E5D5;
	Tue, 15 Dec 2026 14:22:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F09110E8E5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:22:11 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFE3iad2187581
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=; b=Zr
 t2T7111L4VxPmXR+GIS9ALl6lCHNxPVQiytxQtz2qj21PSPmG+kySz3wxeO/pNdf
 xXsSmNWA6mi8nbbYeoNF6jxCbCWgODoqrqBprunKZqAKnVN6kcJzU/JGzvOVAChM
 6ob05dsrehtndmCZ/VZnd21xFP52ZjShe0rXmNVqSeF9NJ5zgUKQx4C+xgKWLN4v
 VfB/VERtfN/IutNq7bBS1nqBidHsb2B/XftRR4d8kF3I+cp6ztysFGuD4xWcsT5q
 1BPzNHSGQwynzZ1VPV3zb3o143kLlWUkd8qaUFTyYv24SW46d4Alv5MNLPwV6DK6
 +9OGtdyuH6A7/qizI53A==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy82p0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:22:11 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-8615cc92488so724264a34.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:22:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344530; cv=none;
 d=google.com; s=arc-20260327;
 b=ZtfZ5UDtwZhfLTKJ90ljXLClmPwzSUCFwKEm606VKMYGFDyysrqDzLltdv90tESs4N
 qws4bgVn58TECdhM5zu2vO7jAX6v6LJwjA1Hg6LjNBTbHz8PrTTe2ewTziCLbHnFwLD/
 G0gR+qiKtYnh34Fd5LKkDK2iLx/w5B9tvvSvPXEnPKXByrGdjho7yg+RnNOJJFl64jRa
 Ruy2Qsaz+doe7JMUgKodShg995ymePjJZkP7V4yavPEu/8eC+Lyn+3rhccdG6V3s8+Zr
 7kvWk1rR+2B4lwxtjqe4H/WmsRCiPG/jXMfLSxc12y6tu8iOVWe597gY8Sx7TkfbAe+1
 /w2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
 fh=XStc+MMNUlaVU6GyLNnMjz6+DZZcaCc4KRbWVvUXzEA=;
 b=hEWQXf1QHrs19M86Tm20T0ozwZx2Vv23cjROCCDsTTkSoWvqXx69afb9I+zeYhnYYG
 pSjt4/q/Cu104tClzUzqpOKHVS9i9bG6LUbjg/Bm6zhKRuJqlKsn1r1RHh+CAhABjykp
 kmqLNXhJw7dBlHwJONMNkZRLksuXK7dKYCXwdQjej8MycTXKJox6nz2BLQEWxIuenxh+
 942hfdVTrB50rF/U0V9QHowO23hVNAwFxYz9aOybJoOCT/XTkFyIKh3PHwD1qHj6hN20
 FKo5BCB+FHDuOxbWRZlzq+u5suG5YfeuwAxxYOQ6zsVL23yA6DKfC5AdjSx1ZS7hweUf
 5Czg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797344530; x=1797949330;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
 b=HezphQGkGwc1ExThe7o5MYB9sjGXuGPyy+yi1Tmzfq121STPsiNyBQZ+w4D67jm6A9
 Mv35BpG8t5B/3jrAnt41oYgXffOfyZ7sBTpTyaS9G66IAf/QJrlBpYzgbWKzo5SMBQvR
 glxWcVGeWd9CLBRA+AMXrew83rbhf6j2B0RI/iHMMSY1ByQVydOlwa9Nt+poPM/62bt/
 oSP6rtS5p57NCsf4h3Y3GPExIYSbXFA9QeN61e1BkPeYMfNicMHXZi1jUOAR9LHopYSO
 v1DiU4zlpdzXQe6x1gnOgUyOk6QS3nXNQKWAkCyfGwkoZs61PYGu1PUnt/FnTc6/SIaC
 m/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344530; x=1797949330;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
 b=Blocl2OMJNPYf3RM6sY3mF+OV7zr3QHk8mlt27Kq80cmcDlFuyBcnT/E04QacYAWGY
 xPEGs+AME0KpmYwmVKppM4YeOTKx9z3Vpjke1XUGFLhQqU7dNlG6A7oCNRXyUwh1iWJB
 NIzWQVFxYNVwWNcdxkzBGurtFv9QTXhK6RY7cA/650WjdX618Y6ONQP+WAYXbjc1s7ki
 KsdJeIDaCLtMN3bXaVtsEXHX4a/GUbr0GwNZY48J0ahRwifOLWlKKhT97/EzVyOj1z4/
 cuiZwIzi8OEScfyUoyGXSDuD0PvyGofhjFq2rj4k+7ySSU6LLvuZZlag0KDuCYL6gFEF
 sQvw==
X-Gm-Message-State: APuU4Z9cB3Ts/FUplpAQbv7XEgbOiWDXfAAdlWv9SrZZ9/cewjFgxTsK
 AOBjI/7Upw1NmhT/LHQ3t6gC5EYI6LehSZxjx7VmG28D+g9JHKkO/hkxQhtLcEWXcrI+eeETTf3
 52SaLOs7p5t9sy5FzJ7EOAhI1JLtK2rSLuf33v6g0ZIlpe0xnGl8K2F0KFjBfzMOZkjU1aZkqeS
 SJ5EI/YktN6LR1IZmHqQMebwusm/3IxU2xkzgGihXbCRuIng==
X-Gm-Gg: AZFdTZc6jsc3Qdgiz+0QzxCeh+uREipNGuRflLpib/ggCi6g76CrqedOJ/S7Thmpo9Q
 0fCF9pvsRCYIS0qnpbx+UmY1YRbdglr6/IMgOBbSWEwZRdMXJdAixTZRsLK6RzTQSRVDvSimfiF
 K/Vs0EErNl0Rska0mARNfplggtbyIjaCcSiajE3BKhQT6LeFeUgKCCNEPmk6FL4pFEybm5wVJaE
 JBU57tNzGpgS7TcPKQTXA==
X-Received: by 2002:a4a:ee06:0:b0:713:da3b:938f with SMTP id
 006d021491bc7-71dfa1ed47cmr1886980eaf.50.1797344530196; 
 Tue, 15 Dec 2026 06:22:10 -0800 (PST)
X-Received: by 2002:a4a:ee06:0:b0:713:da3b:938f with SMTP id
 006d021491bc7-71dfa1ed47cmr1886963eaf.50.1797344529770; Tue, 15 Dec 2026
 06:22:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
 <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
In-Reply-To: <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:21:58 -0800
X-Gm-Features: Aa3M54qvKIAyJqDH_dKSMpWHQPj8zT-eVH87OKefmPgNtQqn5R8HoIqq6TgrZcU
Message-ID: <CACSVV02fhJ7ZnZfiGXv2SVOgX3sihWAxd3KupgJNNq7Ed1kyog@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linux-media@vger.kernel.org>, 
 "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sWDfDFxMglO7BYE4ZEGRzoBJiL4n7ckU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfXwiR2M9Tq0+pG
 u+0AUG1hnrG6LbBOsu+EAhY/+PSoIhIFneyfWFUBWCKITIdD6HBtpuRyQ9Gm1PVP4Y1f6ZYpokq
 af3Fd2qx76VmQyQC+HV404BjN1ZZFz4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX1SRGyrrrESss
 UQUJjSSKt+1KB7nu4qr0ohBokq0TbtwsVwxnN+myzeQRxYYfrTn+b+Bnurf6BsNb+bSuui+WUGe
 T9VbQ6WDVEV4s+t61k3FWLKlEIGSXoB6LfaUmPHLWA+oMgJr7QTp3G6zw75HvJIxUNmwFqPWuaP
 w/cMTPmoXk8kXavnnuPhY54CV87RfjDXmDxxmUofiGGr1PoZsO0g4DkjoU2t/UVefPz3vsKLqQ1
 eJRS/S5OUXTb0JtOvXyms3Lo0HPjHRKieNtvcbaaKPMzeDG0tr2pcnr4SVemHnOoiRTtpLMTG1E
 Q2exdkStovDdKaO1uCiLahikY9NekNsv1O+hX6nMABxOJQih+TeRX7o6GkLd98cXA9O9jh4DL62
 MFNbxnBVL4Y70E9INCKvq5Yfmwbvog==
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b214d13 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=o6jUfncv-RF5gkFFKYIA:9 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-GUID: sWDfDFxMglO7BYE4ZEGRzoBJiL4n7ckU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 phishscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150057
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
Reply-To: rob.clark@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 1:46=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
>
>
> On 12/14/26 21:15, Rob Clark wrote:
> > Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
> > of the function is split out into a helper called under scoped_guard of
> > the prime.lock to keep things tidy.
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
> >  1 file changed, 44 insertions(+), 51 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index aee587c78ce2..2ef041129337 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_bu=
f)
> >  }
> >  EXPORT_SYMBOL(drm_gem_dmabuf_release);
> >
> > +static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_=
file *file_priv,
>
> Please no dmabuf_ name prefix even if it is just a static function.
>
> I'm also wondering why this gets its own function?

Split out just to avoid indenting everything in the scoped_guard()..
but I could do that instead if preferred.  Otherwise, open to
suggestions on the name, it isn't the best name but I had to pick
something.

BR,
-R

> Regards,
> Christian.
>
> > +                                struct dma_buf *dma_buf, uint32_t *han=
dle)
> > +{
> > +     struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
> > +
> > +     WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
> > +
> > +     mutex_lock(&dev->object_name_lock);
> > +     if (dev->driver->gem_prime_import)
> > +             obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> > +     else
> > +             obj =3D drm_gem_prime_import(dev, dma_buf);
> > +     if (IS_ERR(obj)) {
> > +             mutex_unlock(&dev->object_name_lock);
> > +             return PTR_ERR(obj);
> > +     }
> > +
> > +     if (obj->dma_buf) {
> > +             WARN_ON(obj->dma_buf !=3D dma_buf);
> > +     } else {
> > +             obj->dma_buf =3D dma_buf;
> > +             get_dma_buf(dma_buf);
> > +     }
> > +
> > +     /* _handle_create_tail unconditionally unlocks dev->object_name_l=
ock. */
> > +     return drm_gem_handle_create_tail(file_priv, obj, handle);
> > +}
> > +
> >  /**
> >   * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
> >   * @dev: drm_device to import into
> > @@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >                              struct drm_file *file_priv, int prime_fd,
> >                              uint32_t *handle)
> >  {
> > -     struct dma_buf *dma_buf;
> > -     struct drm_gem_object *obj;
> >       int ret;
> >
> > -     dma_buf =3D dma_buf_get(prime_fd);
> > +     struct dma_buf *dma_buf __free(dma_buf) =3D dma_buf_get(prime_fd)=
;
> >       if (IS_ERR(dma_buf))
> >               return PTR_ERR(dma_buf);
> >
> > -     mutex_lock(&file_priv->prime.lock);
> > +     scoped_guard(mutex, &file_priv->prime.lock) {
> > +             ret =3D drm_prime_lookup_buf_handle(&file_priv->prime,
> > +                                               dma_buf, handle);
> > +             if (ret =3D=3D 0)
> > +                     return ret;
> >
> > -     ret =3D drm_prime_lookup_buf_handle(&file_priv->prime,
> > -                     dma_buf, handle);
> > -     if (ret =3D=3D 0)
> > -             goto out_put;
> > +             /* never seen this one, need to import */
> > +             ret =3D dmabuf_to_handle_locked(dev, file_priv, dma_buf, =
handle);
> > +             if (ret)
> > +                     return ret;
> >
> > -     /* never seen this one, need to import */
> > -     mutex_lock(&dev->object_name_lock);
> > -     if (dev->driver->gem_prime_import)
> > -             obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> > -     else
> > -             obj =3D drm_gem_prime_import(dev, dma_buf);
> > -     if (IS_ERR(obj)) {
> > -             ret =3D PTR_ERR(obj);
> > -             goto out_unlock;
> > +             ret =3D drm_prime_add_buf_handle(&file_priv->prime, dma_b=
uf, *handle);
> >       }
> >
> > -     if (obj->dma_buf) {
> > -             WARN_ON(obj->dma_buf !=3D dma_buf);
> > -     } else {
> > -             obj->dma_buf =3D dma_buf;
> > -             get_dma_buf(dma_buf);
> > +     if (ret) {
> > +             /* hmm, if driver attached, we are relying on the free-ob=
ject path
> > +              * to detach.. which seems ok..
> > +              */
> > +             drm_gem_handle_delete(file_priv, *handle);
> >       }
> >
> > -     /* _handle_create_tail unconditionally unlocks dev->object_name_l=
ock. */
> > -     ret =3D drm_gem_handle_create_tail(file_priv, obj, handle);
> > -     drm_gem_object_put(obj);
> > -     if (ret)
> > -             goto out_put;
> > -
> > -     ret =3D drm_prime_add_buf_handle(&file_priv->prime,
> > -                     dma_buf, *handle);
> > -     mutex_unlock(&file_priv->prime.lock);
> > -     if (ret)
> > -             goto fail;
> > -
> > -     dma_buf_put(dma_buf);
> > -
> > -     return 0;
> > -
> > -fail:
> > -     /* hmm, if driver attached, we are relying on the free-object pat=
h
> > -      * to detach.. which seems ok..
> > -      */
> > -     drm_gem_handle_delete(file_priv, *handle);
> > -     dma_buf_put(dma_buf);
> > -     return ret;
> > -
> > -out_unlock:
> > -     mutex_unlock(&dev->object_name_lock);
> > -out_put:
> > -     mutex_unlock(&file_priv->prime.lock);
> > -     dma_buf_put(dma_buf);
> >       return ret;
> >  }
> >  EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
>
