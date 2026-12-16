Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D19606A33F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSnjZi/U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59C5F10E51E;
	Wed, 16 Dec 2026 03:10:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D07E10E591
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:10:41 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG1b4J12025948
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=; b=R9
 Yafhj1VCYNpFjA+LcjUNiCMhS49FwA5v5cxa2UXMhU9ae96C+BG4LvhXRf1P1xIX
 k2aRW2JVKpHZ5dfZGkaaCxdnXZRPFoTsjd9igZDjiUOcbPUu0bJy0e78ykw2/MpH
 H8pcisLrkhaZ27yNrYwUcsSfUAlLDjnRtsOptY20Y8JIrfiVKXz1O1fwLD0fXhIo
 U1pZ1UVXITr9OjEqWMBbJVEl1fU1G+m2cO8J7SJK7EtMACihhNV/Zyyyz4+XfBYC
 r5Ayt4xBLKaajQO1Hukibhk+1vv+5IopFucl8qvVUqWQB/5EkH87V6ExyaAKCNwb
 FQK6W5Rqiw2wS7X820HA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4a9eg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:10:40 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-45ecb9dd589so903838fac.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797390639; cv=none;
 d=google.com; s=arc-20260327;
 b=NDK+H6406407c2lYvp/oQhLYRWlf53tXyeXEBKfjQ9TIs9ppM3OJlMNkjGuMzPSFvb
 PctCBROs/hM6jDtTJB7fLa2Yg7QoxNluK7l3/A+kpSSEqVTpqI1lfqOmPG66EA1VHabi
 P+xd1IEqfaX2BdfVU8GNyirrMQR71aRtqg50AJU3wiW9ktnwcDdaxEi/UsZV8oB587MS
 M4RGDTQaXtmPrdtGREczHqt1hCRkzSu8o/5lyYuRVOWfE+7aBDju5le8y6JqX+323SjB
 XiFNgMu1NfkfB1u2ArAEmKOWvt4ab37RfWyVgzZ39P2KrPims2e54cId6R55oaDo2co9
 SOvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
 fh=+YHTkqUlN65PMZw5FHNVgGNhSrdYRjECYPp2pXJWvrQ=;
 b=cmsLjF7hYaZ2lgyCMoVKiCw0MWS70GomMgNH54LFFjrPoPOGGDQEm7hvrpY9EeeL7y
 8p8ia1UgP8z3SRyjHitb9EYmQeeCh5+qDviybFNtJebEVL3IbEdyV2ItVvwJInxKhNvW
 NaRARzFcRFmu/MOxbPFx4iK61rhkHIksg09K/CZSwCQWDXAHz+pfER/Crkv8cPKIGGv/
 bE3+lH9yTGOFqDqrVpNiJaV9kmPaFN7gaHCHclddLEPZ4J5xkHM01754wtlZGOKapwLW
 A3TWByBz9m8geZvcStDFnx2qtHJp5KJzQrkC7Ep4C2zenaNeCigx/jxAiu6ggUHJfFs0
 vzbg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797390639; x=1797995439;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
 b=DSnjZi/U9NqP0s9crjVKSwLhQjc6UbujdhagPuZf1TYJ1QCywmnsQI9mpkpbPPErYK
 Gtps8Vr8hmH6ki19n7tGB/8zVJm78249rVaZLXFW6Wo2e9HkNWfBlXH6vTaZ3qBArZ+3
 uyopMl5uEwqT57e6rqqdqxcR4zFw7KNJcEv3LUkz9G/Cl+ghI4sqd/lDL13jebyouPrF
 xmCrz9ydIqVnqhE6PaXfKHCYORtCRxhRC/z7vUq+Wro4M3Jq6eO6pR4oIzUTOh5qwn5p
 +0ZxrggxK42fFfT0p6i3Em/Bey4i3qK9VWtTMlwCTd5aojDZK9IWUMW3EP4wE0Fkws+5
 DBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797390639; x=1797995439;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
 b=BJJsbWvdMO3PoZTLFYfwfXa3e6jtJefUhLEyb76+fhdlcApw+g9DsEk2Vhs545uYQi
 9C+fjC7eC7TfjjCtzLevM14Kg9zzLFfv/2IQlxyhygbqxIQ7GFTcq2SsXUOPruOJHT3/
 pn+hh7K+HYz+0rNr2YmMAQROOKpnUXaZWQwGfJT0BBRBiB32nLGW25qRDl5NfTbLAdDV
 gKsMajT0M8zvVWE/buItvqMkh1yDqGynyVIqLCbibOPi2z9iemIOf4uKT16MSFtx1uRF
 G/lv+jfpZm7Q1+ouRjYuG84OF2ou4Z4QqTWZjMoqsumvTkzq9ZZKzPnC30S1UCps7GPn
 lfww==
X-Gm-Message-State: AB4q+uH7339afQp01BsouuxhS2lvGQPhx6HtqhfvX4BI4scBMDur4EoG
 y0OWhiQanAD2Ozv0ZF6vX15Md7yMb6VdP1WNkX42yyLfSr/coZ5ms8duko/tgoQ2lq3RL4CRWdF
 banZK7CcF2hL5OpRhKNCeAK+fIcl49VVjHrQDabkkZe8PevGPA+7UF0/ZMjfFm7YDaLI2pOEsKg
 Gosjnphjhl9rFQJ9GPnHOyzksUoXmfdENvP7qAU1Ze5tfhZg==
X-Gm-Gg: AZFdTZeuBXfV18N3S8TiQyATrU9sju18waGl31oabszPhSmUxnSllNDuIa640dmCcAc
 AaXjYkDdm+IcND4REoi3+cbrHkY2e7lZl8S+guj2DvqbZ9998HEYpw3YF6XYCgjJXzkO3jn/NEF
 tBMxgl7pL3XI3ONsJ3nd261jasFDgrD/r8ZIG1bhmYFVXr8QdE08QmGRyI9nz1ElBnDcKKme2oy
 h8IWFLWt6nevd0Dav7d26iQr6vJJXYn
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id
 586e51a60fabf-50928abf04cmr997935fac.57.1797390639101; 
 Tue, 15 Dec 2026 19:10:39 -0800 (PST)
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id
 586e51a60fabf-50928abf04cmr997915fac.57.1797390638556; Tue, 15 Dec 2026
 19:10:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
 <20261216014705.759-1-arpe1618@gmail.com>
In-Reply-To: <20261216014705.759-1-arpe1618@gmail.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:10:27 -0800
X-Gm-Features: Aa3M54oixZ4C3QMBPVnKrcsHDhfRhZMXDMj2iEBni9vaErmk9S7st3-TfyFdDNo
Message-ID: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfX9VRb471mLWm/
 9K5ms+K1IYEEvU9U2jUI9k+PMkRmgJteQlJtCCtk4luzXw8WLs19kwuIBv7DYIO8Wm1XU8yPQ13
 cVK2ypFT8q7+evUdxV/mZOzD++eWEiQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfXw5M2OEgTaNM1
 7QTBABeaW9Ith/+atsG547xl/te44j7T+DDUz5TZamOWYopgCDgB+ziF84irU/6MwLujouzwDCl
 HoTg63jgW3ixAdyTr+lnHkE52tlRh6pn2q/MmfcuRednmpHzbiXlW6txO7+25RQ/tptrnurpzx3
 4NaLYdU4Kp80dfKuFobIeCHmvAfOSJiMcDBDAH9bSOhIVf/sKPY7c9/xybA+oRbRL7fDym91uEV
 NDniLPhMJecuK8wgfQpVplPC5fh+ruJ5tXD2JZnFzRuSFkdWsHjHANt1T8IowfWVfdvr1ayboi2
 dw89x6DW62xhQZlBNrlBh8vDO8OdQiu+oqTc6YDyJTK4oLuuoQLeUw4sJn9OCqpY+Ezfw5wDwW0
 FNdlBaHGNZREegx9f6i0acO9Rp5eDbwit0AYbmxPipBPDEFrNM9eP5hkI0wSBMluRV8ULRwX7yE
 Sp9MqCDdx2QG8GIcjtg==
X-Proofpoint-ORIG-GUID: qbIQOw2b1IVcdLv3bT3qfFWFBBkkn1uh
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b220130 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=fiujXig0rViN_rf3DEEA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-GUID: qbIQOw2b1IVcdLv3bT3qfFWFBBkkn1uh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160012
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 5:47=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> =
wrote:
> > Use the existing job fence to detect if an unmap on a different queue
> > races ahead of a map job.  This way, any failed unmap is legitimately
> > a kernel bug.
>
> [...]
>
> > @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job=
 *job)
> >               dma_resv_add_fence(obj->resv, job->fence,
> >                                  DMA_RESV_USAGE_KERNEL);
> >       }
> > +
> > +     list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> > +             /*
> > +              * A VMA created by a remap step splitting an existing VM=
A
> > +              * will already hold a fence from the original VMA
> > +              */
> > +             if (vma->map_fence)
> > +                     continue;
> > +             vma->map_fence =3D dma_fence_get(job->fence);
> > +     }
> >  }
>
> The original VMA only holds a fence until the job that created it is
> freed, as msm_vma_job_free() clears map_fence then. After that, the
> prev/next VMAs of a remap start with a NULL map_fence and get the
> remap job's fence here, although that job does not map them: their
> pages were mapped by the earlier job.
>
> For example, with V mapped by a job that has since been freed: J1 on
> queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
> queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
> J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
> it fails with "out of order unmap!" and the VM is marked unusable. The
> same happens when a map on one queue replaces part of V, and the rest
> of V is unmapped on another queue.
>
> Maybe prev/next could take over the original VMA's map_fence as it is,
> NULL or not, and only get the job's fence when the original VMA was
> created by the same job?

It would be kinda nice to have a singleton "already signaled fence"
that we could plug in here instead of using NULL as an "already
signaled" value..

We could keep the remap prev/next VMAs out of vma_list, but that also
means their fences wouldn't get cleared.. which is maybe not the end
of the world.  I guess we could just keep a pointer to the job that
"originally" created the VMA.. or just a flag that it is a clone of
(part of) an earlier VMA.  Hmm..

> This is from reading the code; I haven't reproduced it.

thanks, I appreciate the analysis

BR,
-R
