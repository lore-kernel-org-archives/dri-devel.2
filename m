Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494E6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDH+dQdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeiz/vUq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BD95112B2F;
	Thu, 10 Dec 2026 14:24:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12E70112B3E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:24:10 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BACncEf097740
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:24:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=; b=iD
 H+dQdI3Jmm0KMKros6gbZheK8HieZZIE35WGNZyx1/RguBTW51SVb0jcNRkSP0rz
 hq2Dd5RI7T88am85FzMx6eVWt39rggaI18gGaDSKzMM1bCqYWQHm95stTj4lv6DV
 KQ6NrKIxPEMB+BCaAO9BI/ZRW3fiewx5HZkVL5n1IWUvGmSr6VDRhnhOdMMxbEAw
 53Lg5VbBhbRNIyRH8rr0jiluiDBRwhbqTFUaI6cbV2quetMDhMBu/2q89/SSvaPC
 GEbRmh8Shyw6uycAeZ35KObTawUWJbssEj6WxlI/1pcPthuFj6gBqjwIfpCL6485
 Az+W0ATtmBbZyBEZ936A==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghjdm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:24:08 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id
 586e51a60fabf-4eddb5e483fso1297256fac.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796912648; cv=none;
 d=google.com; s=arc-20260327;
 b=sZ0KLfMB6+cqqUYm4NCCc4zM0P0JNftVCN5qD+G3BoysMPruKHN2i8feUhlTlmFrbY
 3r5BfIGc+I8W/PMnbSV4xYs4yaxbBw375EyJ8zudu2rzo3VnHE+5tghiB3M4RMSZ7ORZ
 pYHhjxXHjbvdDFii1V9idWh2GkNF5zcfbIx/FfTSFOt9uO8z5aExjArkmAldd/dTbqr6
 m8duMpWFC16ahB3iXzbde33nJAc/Qkk0CDVpmNgAnAmhKiIAIIVM8RKyKd3SVM4DYLjy
 yQWK4nKw9/Cz3dO/JF8d+SVj3XVRVf24TxKVNSD0hH3ZKiSUUnCCpxutwWfMqhw7Szeq
 KH5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
 fh=jX6gsVDCd8EiXVplK7xoFSXn9+U1sAqavEoivdRjQaE=;
 b=QJzlU9S+acvqo/fYGR2FFB1Zn/ZvcJRUxDoi9DyxxF2+oTXrodiUZcoFdHMcq8jsBb
 Kokf68FNGuxWO6O43qzgQFm0fNDG5gWDVWgfouUQ8n04cjiRlwPNLBhlgRZGd1hRnWU/
 wOSyeAQ0dYxKOIcKU0QRxec5UMwXOfHWne2fUS+WO3aCCCUDhgvIBcBB/Jl5t/xG1w1Z
 pBiM6UIEFjh9SfhTefEnW5ZYmHRyz1RDk0SqGZb/jsMTsQrB3fTHFOswVUyMOwMTGapg
 bsRAWk4QqQoqwDdPDkcJtZL04gNCRVXQi5JSSEesKZWo2SVAozyjdf5eyB9QzrhSRzMs
 tHzg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796912648; x=1797517448;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
 b=Yeiz/vUqgvMHh6SVi3Y8SHqVmhbKONo9TQBFSDRzzqhdFpzJwVRDYeUMZQpqxWvV3f
 5CNJFkvUCeFlYQxyqpbjzff9TZsimZ6/v2685VGZF4KTqE7KbQhObfJLUGRSxWwBQwU7
 YyYEnC4XwboNzrZe5/ZoOf2JTdCPiErXFWoU0YvL7Du05gI+XANMu3hzz/C/6o69j/MY
 zMOXSjlDGmU/VVj9TBgA/HGSjToioPUVyQFxdpzchq070i38gCVKrcCDJins0J9gcgj7
 7R0NFg8JF57pM6FuVrPpfmfJRYFVW1fkrsq87KZg3SVTShOhBQMpFhWlZr+njYzUqiYl
 ixNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796912648; x=1797517448;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
 b=Xo4wjMD4zi61QQGA9x2sJjhmGxaIasHKUlLG8GfC5faXNpPMEjxREYpc2Jhc2edGHI
 iN7+Y5GAmXegy6ZuQkAONS5c05UT6RzRdQTJYoAXTWWOExGEN2nDyvC2nTDKyMVjidPB
 /Yu76D7Z4WfBWxBdOrf4erpv5YcUwO9qm1TqBQ9KP5tKGJeZ7o/KfxR/nm2mHHELyzvP
 7nvU/tiezFwFmTdXl/LwG/fW2WI6cdq4uf8r+ayJ4f9YMdRJLvy9/L+XzdrxFmyIiwDN
 2eexWNS5S56O2E/QHNDHbwTLnl56tPik1Pz3HodlU5Y0m0kyDtLrKVwXNv1IoVbdtzol
 WaaA==
X-Gm-Message-State: APuU4Z8PHD5DsuCw/xY1X5V8KfA564MGw3w7pyK13j51wEgSscyBNqLs
 +3UAzwst1R8aBI0A/kMGapmYnRGCpILxCtouYrxlbLvFIkfRpDWZTmpDxjrIjKEJjarVpl1Ac6V
 yqWhu1qNRAI1k2Qvii8nOLs89wgHR8gVNwu+haWHrNhqYZpTW7uV6n57kN9OcxlQ6M6ygnM6dfq
 ZRxs9QVyetuGyPM+bG0axKwqn0TYaT409pYPs71KyMswbj/g==
X-Gm-Gg: AZFdTZc4nGRF5OtMItxbhMHfJGpUxJBe4hCbYfxXZ0qtkqxEUbtgOAQW5D5GGlmG6Je
 ebCE3bZ+vQhCX9PUvA6Sp9Yo9p9ZH21QdzVww0tqYE5rKMbsiYyEyya1sXyp+ylRjBZ40w1mOR9
 CDydsUb8nmbPVcEExv4JT1hkOxo5oBsjbfOoLtMjuemHbKMsPwnZIHjPO66BV2tV2TXsiK4Stp/
 HTH7HVmyD9J09CDsxa8VQ==
X-Received: by 2002:a05:6870:5b95:b0:494:7af4:954b with SMTP id
 586e51a60fabf-4f514a64378mr4950732fac.19.1796912648265; 
 Thu, 10 Dec 2026 06:24:08 -0800 (PST)
X-Received: by 2002:a05:6870:5b95:b0:494:7af4:954b with SMTP id
 586e51a60fabf-4f514a64378mr4950717fac.19.1796912647864; Thu, 10 Dec 2026
 06:24:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
 <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
In-Reply-To: <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:23:56 -0800
X-Gm-Features: Aa3M54rTBt2e1w5EoKaqNF20GzS92a7MV2p0vgvYB9kAUWG442VhHri4fFhamig
Message-ID: <CACSVV010qEzskfYv_aAcEmfTwHe2mpJWvibs1psd-+W5PH09vA@mail.gmail.com>
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: yQ6Y9eNTiHhriDTq5h27XYrYlozi5bGT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXz8QMrzSxgbPD
 wHu9qNzlb2yXc9XtHyV/n7jiVcax4Jt3VljWLDtU7cGQnWmW6nd6uFRb2D2R/llXJlYE3DZnPgU
 F5XIQeCxCca2mmkIjcPZriFU2MRQtsa6Wp23ryif6IzzhwCLtyXDlW3Zf6pGVGzCaGt1vp5b/6v
 ykdAeyrKnYClBRJ4t2PUmTpimZrw1hDI3dEAgWik97EKNS42Ved8SyHEqDRyikYVURtyXr+rH3H
 vsYX7GkI+VC/8JfftgCAfDVTGJ5pT6XrlrJwOjwrxspefqCKBb68Be7HvPaPYiTpCwQ0q7unddy
 UM0T9oQLFa0sPbm8PfwrdKJQK1ZsutL659qDwncN/PLWwgjtYR+Z/FVNdUMQFwY6pYV8fdmSMXy
 f4O3RYdiB6FdzVQs95CQfQZ9DLpRyYd559Lurf4x07v1e/+Nhaa/V9RcFtBzGeo1Umze75sYk25
 evQVlo2Yzkepz+aBgnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX5uBRNSno2A/K
 7BHSJlPvAv6iGnw671C+8P9oJ+bEBwqD6DgnTUZShSe5dDE3ZV0QE0mj2CjeU4GkZX+B4O/d6nH
 OdtvE60AAW3Ht9HcwOBpf36FtGr0864=
X-Proofpoint-GUID: yQ6Y9eNTiHhriDTq5h27XYrYlozi5bGT
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ab608 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=VZt09e6tDj3jojEnxFsA:9 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057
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

On Thu, Dec 10, 2026 at 2:50=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/9/26 23:28, Rob Clark wrote:
> > This lets you do things like:
> >
> >       struct drm_gem_object *obj __free(gem_put) =3D
> >               drm_gem_object_lookup(file, handle);
> >
> > or:
> >
> >       guard(gem_ref)(obj);
> >
> > And get automagic drm_gem_object_put()s, to simplify error unwinding,
> > and such.
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  include/drm/drm_gem.h | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> > index ed329408acbe..93da7144d158 100644
> > --- a/include/drm/drm_gem.h
> > +++ b/include/drm/drm_gem.h
> > @@ -34,6 +34,7 @@
> >   * OTHER DEALINGS IN THE SOFTWARE.
> >   */
> >
> > +#include <linux/cleanup.h>
> >  #include <linux/kref.h>
> >  #include <linux/dma-buf.h>
> >  #include <linux/dma-resv.h>
> > @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
> >               __drm_gem_object_put(obj);
> >  }
> >
> > +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_p=
ut(_T))
>
> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.

Fwiw, the extra NULL check is recommended in cleanup.h fwiw,
apparently it helps the compiler in some cases.  But as sashiko
pointed out (and fixed in v2) it needs to be if (!IS_ERR_OR_NULL(_T))

BR,
-R

> Apart from that a few uses in the DRM subsystem code base together with t=
he next macros would be nice to have I think.
>
> Regards,
> Christian.
>
> > +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get=
(_T->lock), drm_gem_object_put(_T->lock))
> > +
> >  int drm_gem_handle_create(struct drm_file *file_priv,
> >                         struct drm_gem_object *obj,
> >                         u32 *handlep);
>
