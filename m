Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7574B606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uvtl8APG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YK2Fw9/s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD8D110EA96;
	Wed,  9 Dec 2026 14:05:00 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A640210EA96
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:04:48 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASMCe1498679
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 14:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=; b=Uv
 tl8APGMembgc8lzGv9Ei2sJH2rbtfOcvphJLkX5MBC+VFet3QzMI4IRU2kTYz9dJ
 z2INAZa0RJRP6br0ctT0NqYn9aIdAq6UztU3UnHw+vKTSbQ6SXAOc+AIJAeYsI+e
 SE0R3zmYEYjX6EiGRCNNU+HNhsT6jerbrMitL569AjkmAzLhx1JYdfT5qkPOFBk8
 LSI56gYb9/cunSo3lMK0hHdKXN9Uxw4ow/wereqEhVtjla8IDChg8/5IK73uXnBV
 JGTf00+sw7SdH4OivAGr0ej9I43QL1pOrRHsnzcwTHayLVMqhmwlxhHkWLqQPHUY
 lbTmUkFyHWpOWeXXSbBg==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com
 [209.85.160.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1byvm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 14:04:47 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id
 586e51a60fabf-46ac13882ccso789551fac.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 06:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825087; cv=none;
 d=google.com; s=arc-20260327;
 b=hgopTGQ5ZIMU5qbCdGfqGKK8BzVjqMajuWtyWc/My9I7tRMpTNBGQpEerHdtJcHJqn
 7tVrFl9gZHFRr5kdGKYQNfUsMxaoL43YGOJMF7ThloXmdFMPEVYOqequG4MRRs6qMn5t
 zD/sUuiyTxOhgh4506hIShUaFzUjWP+90X8Yy5cstdLumH9dZvAdH81LBl8f8XCMOzUt
 3WoxkKa6AO7c4Fo6YOEginMpmjVcnqKgpHiokH1L4mXGf0E6H0QdHmcQmmEIPBkduyiG
 rtKvTJW2xOK4SekRq3q8m+GV1Cd4spTv5cUOgaf2Z+Co8Nc5vcyd+N9jppX3FpP8LYrX
 ZSZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
 fh=gxqGc1q5SRPWYNRty5Y7mbbAajMN+mK8GZc+topMsu0=;
 b=I9RU3+zeGYE1DmXof6JH+6C9B+aNerQxJFzwS4zSj2nRecSPkNEBIjNBgmPP/605Fi
 vrmRB52OJxBv8X0ONt3HIhdtEa6LYbwEYBas8KB6SaHUEU3xfmRsKiZadATqBG2eQqCW
 GV56Rejnb+2QyuLSaSecEm1cGvbGMmHkHEz15cMR4+Pb3L2PL1kbOU2It33esmCbdEGn
 mAOSmqKXvD9X5n3BY8iD2iUbWRkyXj9RwXxLIZbNX7hSqYfaiF7CWhD4IwRNsfrx6q+S
 dcQXYjMoGc1yMCHRPxT1thxr4k3RqojliEulh/vHq3P2hiDlLi7LLxAZ+CfG+0hcDtZt
 6n4Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796825087; x=1797429887;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
 b=YK2Fw9/scwfwFqqO8BMR8R6DVtua2dGFhSdes3OsjjbzVq0+tSUfy7ZFin7vLnLXMk
 4utcZGvClIIHlvRLMl6jTozQpJUkN3KjLvNAodr1Wt3880p8okMbh9rZ15yw5qfIq/2U
 wJklKYkRgOnE3yeQBHF7QNWmRd4JIYyoHk1sgeYCaOOCuDZionP1g06VLhRjDbgoz/8J
 K9sk5NL2W9hVmjIpIWNbT/WW/qHixz0TjS4Yl0Rg7VTI9hGnRw4RpRKr0Zz6G2H1YQTB
 b7B+OcHfC4WKEWRBq5ljDnnp+JKbE3HRze3DM0s4G1jK3Lac2Q+4MDiHWcV2FYtDAMPf
 q+FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796825087; x=1797429887;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nTuc0Ab/KHINtd1l4+gtVG8fb9kyRLVXwDzUZdWl9UA=;
 b=KZdpgzzBqmFdpyQzO3Geg5iJbHXuFSoPlYuDc0gPw4iVPrgptGPZR98w7Gl5xULy0S
 6ZwKapJQW8z5gsplJ8tBpd3BbVNPQkhmLbkGWT373ciTSEaysv7fPqaVkARe52q0oRIc
 56HWEzurAsMyvcX1MaTyS7fTKr3j8NaP30wSHhYuxYvfWYAhwbQsuHXeGtVCvC0MiDAl
 /WHSX7ff6wUoy9UhVHxtbTqqcKIJzsnPHcs0HqrNWU4QQY4qyNx5LRClohzwIn5i14Sr
 xJ3JvN7d524PdqLomkhVyXfqzLR8/XNbJr0khc2Tv8d6zhGJ31Hg2NDsY/NecOmu5u+7
 qeog==
X-Gm-Message-State: AB4q+uFVrCJNgvC5i56HgYtwLS0x6lXaOievno5peX5mQb370cUGA0bE
 JIYJtOC6v7LTnRi5rCiYR6a8AvX2+O/VukeEHlWk4oqnynPS9opnt6JEYFQtOv8MUshzRcEAI8l
 W+xxsFk719TbADSciKziZidckrx6tEzswOtAvkZWwMm0al4o0FdCGNWPUme4bJoRR3gt6S2XEMK
 QkX37X0ymqPtnE/Ecwt0PXLvqS+L5bP9PxzOozn1BeKylBFA==
X-Gm-Gg: AZFdTZd+LU8yugvKxmVpV3fViOeVt5wUtq0KTMOlvZ4HrUwtuWPVepTSGyQ8fF/Tocd
 7MoD/mNKJzHSIY9aJa47i1UdAsU7oQNNvZxHYFqM/LKOAH/06CX/hh/hs1yfj2oPJhDpWHdw2yg
 5dJFWs08HmwAWSMVdgQyccQKx02ejzkRvp+XocJIXC4XW/l/+QczWOfaBRRMYANG19ClQhPVZIu
 3OL//iWHTcBH9sPvto2fQ==
X-Received: by 2002:a05:6870:8193:b0:4c5:badd:8846 with SMTP id
 586e51a60fabf-4f5132bf5d0mr1739021fac.20.1796825086788; 
 Wed, 09 Dec 2026 06:04:46 -0800 (PST)
X-Received: by 2002:a05:6870:8193:b0:4c5:badd:8846 with SMTP id
 586e51a60fabf-4f5132bf5d0mr1738993fac.20.1796825086367; Wed, 09 Dec 2026
 06:04:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
 <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
In-Reply-To: <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 06:04:35 -0800
X-Gm-Features: Aa3M54oDMB7bx8oGTSrNStqXvO9V4jTA4hGGby2auVg474Ue7SsFaZG5B35PlHc
Message-ID: <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: B606cgEci0yo3s-BlIDz2Yzu13xhP2p1
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b195fff cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=V2sgnzSHAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=Je2FYa6uP1TudNYl2HUA:9 a=QEXdDO2ut3YA:10
 a=y8BKWJGFn5sdPF1Y92-H:22 a=Z31ocT7rh6aUJxSkT1EX:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX/KLt559suAxR
 1ZZ66rAZFOlrR3E5i9rJOs6oQWM1GbLLv7v3+SWyW3dYqPtC01vpS8W/7tXzKXwlmWXMSD8mLZI
 +UbuTZ4gkfsHqLxKjJAIskjtRE3ST/wKlVMDF6C1El/cop0Ck3jw3MbPrp4r2tUdb70Xkfj6czp
 VOGwQLUf/4yu9hx3V/9MVaHAPsdy0aGVIQfpL9bdSxhj25L8YvkWW4spJNf/6O45XLxBZBDkcCb
 is7K3UZsi/Evme6iKiQ4FuM2GZjKMeLhNPdtOl0+qXDBU3bkBGvhyUo9Kfyb3uhf9JR02bx/S0a
 3z6z8s0OAnBT/Wrllq8so9ZcL0ToCEI00L1EBnZZMHYK9NxB1xOk2PopnramQ32170gKdKLGUxx
 7I1fcga1t3Njsvwfv9yPIdAwfucPS24ze03LtTGdGDKk3EK7HvfsX44dyRI3CSlO3Qkx2i0kBNc
 SD7/4jI9Zt88NBX4XYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX0L3X4ntFkSCb
 E8HLnu074f5wB1Wnt3zAueGSfcWBVuEffa2fiLpUYbX0VC+HCy21UKPB02WySH7VGaBxF2puO8D
 8dKdOU/CrgFvHzPveXgjt9BviF7l6r4=
X-Proofpoint-GUID: B606cgEci0yo3s-BlIDz2Yzu13xhP2p1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090052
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

On Wed, Dec 9, 2026 at 1:34=E2=80=AFAM Tvrtko Ursulin <tvrtko.ursulin@igali=
a.com> wrote:
>
>
> Gentle reminder if anyone on the msm side would be able to give this fix
> a smoke test and r-b.
>
> Thanks,
>
> Tvrtko
>
> On 03/12/2026 14:38, Tvrtko Ursulin wrote:
> > Check drm_sched_entity_init() return value since ever since commit
> > fd177135f0e6 ("drm/sched: Account entity GPU time")
> > drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity =
of
> > the input parameters.
> >
> > Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> > Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
> > Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> > Cc: Dmitry Baryshkov <lumag@kernel.org>
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: freedreno@lists.freedesktop.org
> > Cc: <stable@vger.kernel.org> # v7.2+

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> > ---
> > Compile tested only.
> > ---
> >   drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
> >   1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/ms=
m/msm_submitqueue.c
> > index 8d550d281704..16852cf0c081 100644
> > --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> > +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
> > @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm,=
 struct msm_context *ctx,
> >
> >               queue->entity =3D &queue->_vm_bind_entity[0];
> >
> > -             drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_K=
ERNEL,
> > -                                   &sched, 1, NULL);
> > +             ret =3D drm_sched_entity_init(queue->entity,
> > +                                         DRM_SCHED_PRIORITY_KERNEL,
> > +                                         &sched, 1, NULL);
> > +             if (ret) {
> > +                     kfree(queue);
> > +                     return ret;
> > +             }
> >       } else {
> >               queue->ring_nr =3D ring_nr;
> >
>
