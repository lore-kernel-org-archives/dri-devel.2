Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D325606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lm1S6x3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpDCBUgo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB58C112B79;
	Thu, 10 Dec 2026 14:43:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50402112B77
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:43:32 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA9ibwj3562612
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:43:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=; b=Lm
 1S6x3QyaMbtGG48L4fgaxz8ACW1P5zpQqq57papVZct9sZravyneQaQAq/8EeIam
 qL5DLfBojxUCvojgcfN2gAhDXtuWq+k/mQxavEzQVHvnJURygpam13olwnC2AC1E
 1SkUWHrbnr/JcY7fH0h2jp/M7lE1xzRcolCP/Cqb6IUz5sdztT4SU3FHx+9vyqSe
 XfXm9YPmajTC7PN8ZghpUxYRmlCPOBSqySTylBXzB18+LkKIr64lBREyE9K74qAZ
 rmoKBFxkxk6LJWDHidASvyytcAdBZXmkVEECNVSaORRDGuZM/WZq3bCMIjOfQf3W
 GfpKcSP4yE/AIohi/gVQ==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com
 [209.85.210.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpuung-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:43:31 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id
 46e09a7af769-851f720d7afso1375450a34.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913811; cv=none;
 d=google.com; s=arc-20260327;
 b=UjLMPxzrYDDkPMvM43PRhAdL1yvS9tLzNOr6/ysfUSwh50XpIQI6HALiz11u3dr+MH
 YCZQKa0i1g+Pk9bsqXKFOOe255puVWxA1PmqX7W9aTAeBaZH3kAeSGvtDzAqLa59TeKr
 VDDKNFHX3uoJ6cCj5g0tZx8BSNpMKNJDBr36oSLe/FvSOiVsXEHz+Hinyd93Bn+8pIRC
 dcowLF0IGOe4nzPV/9d+gukwIRI0pMikz2TnUdVeOP7+xe2rzRVe5cU/Lt6mqBbuZWY6
 qNgtq+JwPFztokH7i8WGnF/SCRH3yHwSBpw14lMwGHFK6dbqMkDqtOVXLnevzkMiqyhT
 nl0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
 fh=jX6gsVDCd8EiXVplK7xoFSXn9+U1sAqavEoivdRjQaE=;
 b=C2dDW3FVA2qot2u6rrceRqY8XN9twaS5VQFOS2d7yquaNkuGFUQb+OCZq86hf1aZdK
 qYT3W1htbf53L+4/wk8dqCPI53sfSYfL4zxwXVVcoo+m52knepz7Ucib8vuPaM+6bMv1
 w/WDccpEFyd3lTD0yyg0X/FONJG4S7SkWnJ2CJKOhewFq4IKjHNGmFh6sK1+C4MPkcRx
 sxRfJiHyN2weN+BdL/iCg3NNo+mwgxU2X5sctCNDzO+Sqv66q6aUf86jqMBwxUJl+gnw
 s4zed5BQB91wvma2Mk8XltRxqdJPqWUp57jLw+tV/i6rSLfpVvPHyU2nZ6Rywd2O72Ub
 FfQQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913811; x=1797518611;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
 b=PpDCBUgo3Qh6rKgeGqgqe28RLU1dzJhfOXJ1iN04SL2agmtnoh5rQ0RLXBZ85tq54f
 BV1SmqdlPDPtlCNW7XgfStiLtzyU1UmIRwIilnJNvuPGDDPC8l6dsgTi1foDJ4v9dD3c
 aOZAoh4s5AxINGuvufuWk2WG6EKmx2jh/mLRA5rI5/4G4uMS0dvvuUVd5/sXjRnOTSXw
 38KV7Frc3aBQGsXHIvoRnI+tozL6x2qqjGFYx82NOMxWv7oL52uOwo177Y42OvlPjF20
 1A6w762vjH/92o9tMPk15esykq30VYNSpVzo3KvsR8r3aoLe78xN7kMHmz0eIx0O47pR
 y4lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913811; x=1797518611;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
 b=2iagkE6Gfk3ek/kRoPgOCyXcxksQ9mn8ebs95s5GRjH047JCv4iflJGG05Fxjjo+pX
 njCwXlnD9fG7ROriDOk837UQBJ2mnghik7I6kLLZ8nPYQU9rEfmSCkD9is9vvutCznmY
 l9aEz/bdAxYD2K3RjfWa2LgGY763UX2rwrIqu5dqmyM8YqswFEhdkP1mSeOVOgbXjM+s
 znimG6I9xaIIBEm3W9HRqzB/hLYERURYTve3utGAYn+EmJdWInarWYLSjVsRX5LGyQuX
 Hj7zmmJ0go5areoUKtA4aC0RLYayFN/IPUKBc5NrYS5fZazRb2dThro2E5LjtNcNOH8v
 exBg==
X-Gm-Message-State: APuU4Z9b1IYPMLUCzUcBHH9dg5g3c5Lc1mpB0pdTevn71jEx5WAQZJvu
 VILTMMDFX4KaB6q4H8T5KnYUVpUeA31hKdKVMOPDleJMd7nIT6jQbHYQsZqzxdWkVn8ECpyKGIL
 wPNVOYQ+mEaGA9x2nSLLaM50iTxj1GP9+Mdnzpe8NJftrhxjd+w3hCfroa6XRySftGrYwa7wwij
 ubKIcxX+oRndWieIUglgctKe9GtSyB6yJI8nkBG8ww+dGQxw==
X-Gm-Gg: AZFdTZeT/y1kH3TI0jAQcxxAQekAyksgkT1UyOHwyZfYBiycZ+P/YzxQq4ggtuhYwYV
 F35GXUtNR76wGkxOQp0+qQ1cC478p6ATqwrrx0TAylSusBnnNwDNNUBWTeu1zLPH9wkL6guFXB1
 6jqS3EOWK7zs2Qu2lKbmnBgzQlfAbrx/osU9Y2gQxV7sXZAIKj4kI4+C+U2CowHpW/6xSqf2a0K
 uzo6bUhvuCde/gV77Qylg==
X-Received: by 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id
 5614622812f47-57f93fc05dbmr5356683b6e.66.1796913810924; 
 Thu, 10 Dec 2026 06:43:30 -0800 (PST)
X-Received: by 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id
 5614622812f47-57f93fc05dbmr5356665b6e.66.1796913810483; Thu, 10 Dec 2026
 06:43:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
 <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
In-Reply-To: <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:43:19 -0800
X-Gm-Features: Aa3M54o_D8xV3T4_-IchlLjA7s65SYqr4cqq9vPDDoc15v7YfV47lb3Kf5M6GkI
Message-ID: <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX/G5yVGGoju8X
 P71+CgQVrw+W2jyqSZeWKiLmxIbDhpB04Khw1459i3wThq1dmhSp9NN6fb3k7GkbwrDGP5QqUSe
 6sS79Hz78BxN8zLqO7YR3Ps392YL3zs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX+Emd92JUXvPm
 0IJu/+a3pV8iR8RqLkIEygn7Iw541hHPwRyNJF+zwCorQ6ch6xEehKE+glLaSDUk3FABi2vL81n
 pP1d4LVxmYDURVZKpWTP88+NVrtfThVWS63Ya6FC2YjOylKyw5SEV8zG5hgRZee2GBiQH/cs3SP
 ejWyIJXGmjhg5iRmxXEFvYdYQy4R38L7QyQ/iLqrUWavMvtr5D2e3DYiHuAhRTNRD5Rhna2Ed2J
 SEhd1tWh0+LpJSEc61S2xxv5OlpflpOuyrbchLYPiznoeqBik92YjQ5Kbsd3y2mV1Z4G+Ol6SLV
 hE5ZEn9+UHbABCvKyZNrZ7F+7jVniRsTA2cXYE3x4ndLkS4R3PFybTvMUzdHF87dYsXnd8WRwJi
 jj3NzBrBCum+5Hinef78fspWNd0NLrstCglSeORJ9A9l6I6WyOaOdiNDC1sJzC7ZTH6cEnq9cPF
 11PRKA+dwOrMYScbtdw==
X-Proofpoint-ORIG-GUID: AAZiKgWood7azlbR6R8WBv9vGmwVxWBg
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1aba93 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=VZt09e6tDj3jojEnxFsA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-GUID: AAZiKgWood7azlbR6R8WBv9vGmwVxWBg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058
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
>
> Apart from that a few uses in the DRM subsystem code base together with t=
he next macros would be nice to have I think.

Yeah, I should convert core over to use these.. before I do that, does
anyone have strong opinions about namespacing (ie.
guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
expand to static-inline fxns so symbols should not leak outside of
drm.

BR,
-R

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
