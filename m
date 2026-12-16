Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79F7606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4u9o/yi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koUJWVX7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27D8F11286E;
	Wed, 16 Dec 2026 13:10:11 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBE7611288D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:09:59 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBav9X102025
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:09:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=; b=o4
 u9o/yixB3k0wOMoUhNl6+/dzx6avYKwVq837TNodFBzEM8sjGqtvMBX7vDw6Vg8O
 jf+USOvqujFeQe8wZ/8QvE2eJWKAlG6NsuvQhbbScH71C+kiYj7z7OJqbsDjY+Qy
 5E85JSpTtgj2OYY3HuO5Meo6QRlYdyT6ceijuHy1jaaZgdnR5nPWA36YVe6gLbQk
 0RFJ2lYZ5019gfzvgCNvZ0YvkqjkiBWLnULLgJDWL2+XeTNfgTBFSxXC5iioKJTc
 ocFBvqItCC+d0bXTN0kOEyv75QxOqMjffubRT/AUbzax0O9tFSFphOXdo0ttkQnz
 DhIJzK6tvJJ9Us5HiLsQ==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrg42-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:09:59 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-71f0c240b0fso588232eaf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426598; cv=none;
 d=google.com; s=arc-20260327;
 b=DZLQ8OuYx6eIMsXYo6+PYmB1+7ruz+caxrblsCTZ7lR5Hh8xHgtxm2T7wRP4x0lqWw
 fOeNfFJgS6KhbDO3BAiRkXJIh0Z/kcJwKmeW9vDO0k2OuGdmlLcRJD1oMozZGeO7wCXy
 Ws3rdSS+NeFfRgkzllJ+x3xPKl3n8FEdMNt5mG4uOTNiyZ8zaDAdeLj7PiSh7zpB3S/d
 mqYs6wWRJ8ZPhpOMMaLVqee0B4JbY8kZ9/Ip4/P91+0fhmcSU0Dq5iW1/rIwjsaiQWEJ
 BViV176GGAESc/sdJjJ0FRD/JzJJBXeeYhB2JioYQD/x6cxr00xKNjCanmS9xMUhChrM
 e3gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
 fh=RQXzAnB0tMDvZOKT3sojIkG2xG039F1moHaa9mdQ2cI=;
 b=oWYq2a8MrPpPj9MNcCortKD2jVWTZy5t3juIh9hlhRT013ewqq2u0oBhyMUkvPfH63
 GwWay8HUE5SImblPSueTll8fnRAhYPVwhF5ZeFyJIFXrJkSAbnOpDArjGwFOW4+t7kxF
 5cD02uB/CEZVdOWQFXOz2nFQz2cfwBZeEBE4RMyoyfLIjtZzuSaIxkHSKAFtjA14oHfE
 SNlRK7P2HYAqIA6etr9Dt5R9gMgeC/nPQDKdtWiEn6hU9ZmNeAGdHQn6sm73JvKNz+IJ
 tgq98Xc+Ct/ToAJt3Su7fqDW0vgU9SKSh0gsdvpbsJNlmyMZTI+6l7ZCTVFIs9BRn4c6
 FgrQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426598; x=1798031398;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
 b=koUJWVX7O3jgROgzgSWBkDbgj3h/iHPInutcOmeZvsPyCOTQnIbCiCnZeDB3J/v+A1
 lcOm9MvynIR0J9PlD+Hsl4qQbtl1WtxLfwkkjWovs+xHXlfO1ECeOVWNTEjsT2Fd2dNs
 vyshCOpIKd84gg7N0dQMdSp0yNH/uVwkM1EPq0EacfawoHaDrfNKuvNKB6jQBVFUg73m
 0feAayfdvC6/eIuPvMRvF+TiN5NLSDuUkHE/MzkIzgjcCJMrSLCOycnYLxq1dnRpHOWE
 84eUUp3LqCp4Sfj+RlZnvImqpVleZ0QIvwV3HsubXILeC6lc+57euymQ6/TufS55WYa/
 TErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426598; x=1798031398;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
 b=xeJZ6adBZUFJSBNGHV/IAg2zwcGhYSHJvoHz+/mTzLCbynMxZ79NRG8PTB5kWYPJFN
 upmawLmsGrOW493REUmUY/ZxfcKE0TvYVsAN9w7EDxTFoWZRxf+mJJyg73ATIdvXsesi
 vDFSwuZf881SgMVWyWXNovmEhaBa/jEGR8gZMN1AfkxG24fsfpgB824ZLgUQSMXINjwo
 ftGyaN5qkbDrUJoCEXC2ud3wlsIru7UuSZQLgoTVcakfmlb8visNF0dbvIWEOKDIYpxg
 f3rN/nZlOT4uLKQRGZ22b+7oUCalUVPJe1cvI4nh7j8PyvCA40EGo9bL2sgJHn3qDa80
 zbww==
X-Gm-Message-State: AB4q+uEI5x3TcbWSkXIDVqbfm0BZbK+cxPSbCDUZiwkC8k4m1zZOixwQ
 1zSNd4KBQgqXwzg3JhREGYoY/eh7Avte6cDrkbmu3qX2iTF36mmCKZ7nP/8JqRKnhhq4XBfp1rW
 VOkQzHC4fmL+nFg2Lry6a0+OimN06nItx7MsgK0dI8chX5z6hAVLoahEXv1WieqWG11+Epq9Zhl
 duOjEq2rxf7lDMTl5toomVYTjk9qYYezceihUbCHDtGk65xw==
X-Gm-Gg: AZFdTZdrvU8ogt7/nuDMpV51pLleNEZDwXwfHVITmnTQKYqrMiB1Q7iAZCl4oEXbQEc
 VOE4fHgA2PI74DxOKlmKYfPGGRUN3kM7glfkIzxij30SdSEa7rwr2WQTNwKtryXPUCYzCwSLl8R
 4rBwnb11KjA3rZ34lJVt/jlab061ZnB1BwA+b/mCjhZDxlKoS9p2+u0mdSMDA5Tod8wu7OLaXuS
 GDU+0H6nO0dLvwa1zjuHBF89hkVgD9z
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id
 006d021491bc7-71f6861cf62mr1584376eaf.40.1797426598321; 
 Wed, 16 Dec 2026 05:09:58 -0800 (PST)
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id
 006d021491bc7-71f6861cf62mr1584358eaf.40.1797426597895; Wed, 16 Dec 2026
 05:09:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
 <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
In-Reply-To: <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:09:46 -0800
X-Gm-Features: Aa3M54qXOCGGmZ_CSnetSyW6CR9bWd_RcR2q3kNukxZ-pCxMhnYh5rKeX7vaa0k
Message-ID: <CACSVV01K_OLNsTrt1W_yRnUvjMFoUWwF8O=st0yG=dxXefOr8g@mail.gmail.com>
Subject: Re: [PATCH 2/7] dma-buf/sync-file: Allow split
 allocation/initialization
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
 Connor Abbott <cwabbott0@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 "open list:SYNC FILE FRAMEWORK" <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
 open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228da7 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=2X-eFog2aUp_zU-trU4A:9 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-GUID: DcthhlhFhxUmpnTFCCBmjARDTPY4bSPi
X-Proofpoint-ORIG-GUID: DcthhlhFhxUmpnTFCCBmjARDTPY4bSPi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX4G650T0i4JLb
 qfji/opxgOdt0JwzykqQpayJkc3q4xWkPNg7Jb6myRP3u6+YXUvWkjazWX+P1fhIRuGCGueG6+D
 LT5ExO/kIuZr0Dj+DXAlPHr32nxCGwQi05YdsAT3f3VKX/YSksqU5Is84TzGL3FUqbIqeViHuOP
 o1Rm3ezlL45DYKg2Dj9fkFb/PnIC6IxFJQPxBFQKPBrAktr1+VACkFhZz/MhIm8jEaZ4OF12GMq
 FojffQIoVq9ZtgwYbEokaqeXLAg5/dOIwInV/HYXuddHjIT+ISOKVKJPn4/kzBmrr/sVAJ8W9mt
 EHDlx0cgUxtSDy02g4aEzNR6CASO4romvQHg3np9JHPTrGRF07tsJSdyn5LtEg/pHdgxVBZjooU
 mlFySCLOD3bPJ1yh2wM+u7rJPGyr7i9EH5jkqHVUQkqptNj6N+3UwigqbVCsCG4qLwcrxhWAyQS
 yEc6MAt423WtOHlhbaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX0zowFmZnbqxM
 AV/8dLJlJpTW4f0UzdBoJjNMzhzYFkG/5L5fcS2X/17OPR8JhKm52IxJF0qpT62hzVb/HZfv5hq
 KGVKkp/a8rT/DapVWlYT59cuI/yyXkY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052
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

On Wed, Dec 16, 2026 at 2:25=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > In some cases, such as drivers utilizing drm/sched, we'd like to move
> > all potential failure points ahead of drm_sched_job_arm(), which is
> > supposed to be beyond the last point of failure.
> >
> > Enable this by exposing the existing sync_file_alloc(), which can fail,
> > and adding sync_file_init() which cannot fail.
>
> Yeah that is one of the reasons why pretty much nobody is using sync_file=
s any more, that was not well designed from the beginning.
>
> You need a rather complicated dance in your driver of get_unused_fd_flags=
(), sync_file_alloc(), submission, sync_file_init(), fd_install() plus all =
the necessary cleanup if anything goes wrong.

The fd part is already covered, the only missing part is this
sync_file bit.  Which is trivial enough that I'm a bit surprised no
one has done it yet ;-)

> I strongly suggest to use a drm_syncobj for the command submission and th=
e later calling DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD with DRM_SYNCOBJ_HANDLE_TO_F=
D_FLAGS_EXPORT_SYNC_FILE instead.
>
> If you need to get this working cleanly because of some legacy userspace =
driver stack then I'm ok with it, but I would rather like to avoid the addi=
tional complexity.

It's already in the uabi (both sync_file and syncobj).

BR,
-R

> Regards,
> Christian.
>
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
> >  include/linux/sync_file.h   |  2 ++
> >  2 files changed, 30 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> > index 2166bbdf7e4a..18244bb68914 100644
> > --- a/drivers/dma-buf/sync_file.c
> > +++ b/drivers/dma-buf/sync_file.c
> > @@ -20,7 +20,17 @@
> >
> >  static const struct file_operations sync_file_fops;
> >
> > -static struct sync_file *sync_file_alloc(void)
> > +/**
> > + * sync_file_alloc() - create an uninitialized sync_file
> > + *
> > + * Creates an uninitialized sync_file.  The sync_file must be initiali=
zed
> > + * with sync_file_init() before it is exposed to userspace.
> > + *
> > + * This is useful for drivers that need to move potential failure poin=
ts
> > + * to prior to arming a fence, as the allocation step can fail, but
> > + * sync_file_init() will not.
> > + */
> > +struct sync_file *sync_file_alloc(void)
> >  {
> >       struct sync_file *sync_file;
> >
> > @@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
> >       kfree(sync_file);
> >       return NULL;
> >  }
> > +EXPORT_SYMBOL(sync_file_alloc);
> > +
> > +/**
> > + * sync_file_init() - initialize a previous allocated sync_file
> > + * @sync_file:       previously allocated, but unintialized sync_file
> > + * @fence:   fence to add to the sync_fence
> > + *
> > + * An unitialized sync_file created with sync_file_alloc() must be ini=
tialized
> > + * with sync_file_init().
> > + */
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce)
> > +{
> > +     WARN_ON(sync_file->fence);
> > +     sync_file->fence =3D dma_fence_get(fence);
> > +}
> > +EXPORT_SYMBOL(sync_file_init);
> >
> >  static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_=
cb *cb)
> >  {
> > @@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *=
fence)
> >       if (!sync_file)
> >               return NULL;
> >
> > -     sync_file->fence =3D dma_fence_get(fence);
> > +     sync_file_init(sync_file, fence);
> >
> >       return sync_file;
> >  }
> > diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
> > index 790ca021203a..da0ab3dc1d1b 100644
> > --- a/include/linux/sync_file.h
> > +++ b/include/linux/sync_file.h
> > @@ -55,6 +55,8 @@ struct sync_file {
> >
> >  #define POLL_ENABLED 0
> >
> > +struct sync_file *sync_file_alloc(void);
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce);
> >  struct sync_file *sync_file_create(struct dma_fence *fence);
> >  struct dma_fence *sync_file_get_fence(int fd);
> >  char *sync_file_get_name(struct sync_file *sync_file, char *buf, int l=
en);
>
