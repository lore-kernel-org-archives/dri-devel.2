Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF9D606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cyo4IfgP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EC5911288D;
	Wed, 16 Dec 2026 13:11:09 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36E53112891
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:10:59 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbDt5088712
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=; b=YG
 499ABxMIgaMacCrve+L2yse1shr0Oz8k8lBNSSyj+EfP0fstyZr6fCR8t6r6qe8w
 dchm+j4vvBNNXTJs9V/85kZ8HhM/jmkiXMl4TKYAUgZAE+sxbiQuJGTYvG5sy8Oi
 r8NcR8wOTb3v5FWVy7zgQeZfguoIrPoRP1NmaODFyvWnpquTBPcXyFMs5x8pq3B8
 9na1uN68WsyUNsBCDZQeG1DAzkDuX1IcPbRe3o2wf9huTPuSVaKRWSpRjDomFh6/
 lnlhLxtfPIaRBY09bzJSpp1ZsAfoMOT3uuOxSZIBFzkRdESgyGxNar19THe3b6Ls
 0DZLZxEVm6j9V5++JoyA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2s71-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:10:58 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-50a0752e9f3so392537fac.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:10:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426657; cv=none;
 d=google.com; s=arc-20260327;
 b=ejLuHt23rrNFpIdynaQAHXd6JA7WGUk/rZsdd9YP/yyGhUxfRcPJCPs6eEGAV3IbTW
 REoEf0SkdevA56/Cri+2xupR14yrCK8eqLwsU9ApH7jZY+W3ckTayYUGujb76NE0eKzp
 GI0lkTR70bV47hTXqnMuEF3B9TnBedSqCpjrUJKp0QVCVFuWdgVk6gDA2gw5ETnMwgFW
 Ef9oF5FxO6i1fH/Nmmgnmt4WT759gvDKz6s6sxmXH16ZO2J7MX22NrxacrcDbXJcIOLA
 PqN60XErjjUZ9N19gHR5+26r0T8yFNWo+UCZ/Ds0fd0N0+CoQzcN/0B7tlb7LyJ58fI7
 h8oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
 fh=iKWGuE/NQt+7uRlwPFsct+W7KnLOhMPm9cyH6Xok9fo=;
 b=embMko/1kDHIjudc3MXy5GQml5o7bCwixjP7X5lzDWU+zJY8tBqTxl1ZzM/tl3gzFb
 WgGAMlyWN9Bw7E94jDLf2uk8d5w6MVP9VT+6p2Ha46WjFG2mvdfCONwQuraCi5nuLb9A
 20EvPjXI0F9ZQb+1lJyCsjQudxArLZiyZlt8Ie87klbSeWgdfmHbITLBEmjvNlVO7aAL
 n4qF4PMYPO3jGfj+WDJ8qDiK/kt7MkL8C7gFf/uf//Q2QbpIwOj/D1FtGQXC4DZHCxGB
 u0QrYFvGx3Wh1aOmcFGeP9aCM2j55g2VjbRll+trM3R91FULkpixGgCbMNX/+ymSwlvz
 oQuA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426657; x=1798031457;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
 b=Cyo4IfgPBoVNk281iA5BX/CLmypxOcIhjIlf1qjBMDstjcrYOpe9gLntrJRCD/Edv7
 bzBHYOWrPmV2PzBFZaSmi5VnVbgOQb98XGf44qMbZt13GLreFmQo0MZ9bakOB8/rOJHf
 +tN8x/d2Peb2Szw9XPqkPLqu4JDBQKdOE2DzYvnuYmqPhX3qQ5kGIZiukw6mbvVdRWvx
 VGNZ4ORKghVyb9E6V1dn3I0sjMjw6YI5dwUzIhPvYUOW9xDQGuKbCgCfjsq7/4RKI7cj
 6abtxQYvrmvwqzEa6uxlacyOwge9E4RqfU1bAS4j1Wf8FWWPQPE29UVIzBY0AU2w0O5N
 KSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426657; x=1798031457;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
 b=AkJqhyuNu4QUDG6lvtdRJUO6wkmEH/K6KiVE/FTF9mbdJzzAJUagh8mqyahOYwRfIA
 GRf/l5E+tlLzf3n4gmMxY2GtgOmMEzLuLsFLyUbZK8sKmt54ZyWf9g6e7P8WA3PYInJT
 htnXVLixNvQf2OR/5guaa4dCmZ84yfY2dGTdB0cbN4UFFHFzVr8H054YrcW6LFAPNxGz
 HbMmQ89IIgSD4PnvY8B0ljUfebYJbM2lsmifl78c0Uu+KSZVdSi0iFK3C9UgDBfrS8DA
 xrHyIcuA+pAhbkKt5e10hm3xYwgfMKBYAxKJLBpxImblU+3+JlyzFRfif96wW4EUwH66
 lTTA==
X-Gm-Message-State: AB4q+uE63gaX1MzJrzB2Pj9iRP0q+l98XXeRpbyqqoM7vQ1hzOqV5lxr
 1FpGjttRX67JEMpyREtAMr5kNghhlMv7AuXFcTl/MsPTfL7DXCeSktP4NI0Ph4UQYNr/BFXi9+n
 HK4rqa4ZSLQSN2ct2VtcvXfZR902eNqG1f2B3NU3GnqB2n1Ac+LFwBeR513q33uuNJoXLkhgeYY
 +ThjixePLwxiL2ARAFPJYMsoO5NAY4mqFSKjFP0eDhPytJ5g==
X-Gm-Gg: AZFdTZftegY7fRE98WVTeivP55Idl7l34+IrjA2YBwPQWbFMOCwFhsaVBYNVrfydHHI
 O9+ZNavryT14E6+C7V27niTfaN5p4eGxLhWkUZvTjQCs/Z/KvVCdTbpRGNGHs/03JMO4i5A0ELb
 8B/da9U/JkPl44Wi8BG2Sl7IkTEvr3k38m+xWHvYrdUsEmSj2p8qIq9zwvWNvUI3wykZBl2uCLI
 THe39fn2jpkFUzgXT+s0ZfK6/OFm31c
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id
 586e51a60fabf-5092234f80bmr1580612fac.17.1797426657300; 
 Wed, 16 Dec 2026 05:10:57 -0800 (PST)
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id
 586e51a60fabf-5092234f80bmr1580591fac.17.1797426656836; Wed, 16 Dec 2026
 05:10:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
 <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
In-Reply-To: <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:10:45 -0800
X-Gm-Features: Aa3M54pWl1-QjMu3o_GlV4nwWIbMkr4RZOVY6HMCnWqGVEBijVYq1x2XsVrogS0
Message-ID: <CACSVV00fhY5S0xgk4cp++FcRP4L6X9aa1cLeewh-yMfcb1mgyw@mail.gmail.com>
Subject: Re: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
 Connor Abbott <cwabbott0@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK" <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
 open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b228de2 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=KYGn5dTgTlxWiKzkOHAA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-ORIG-GUID: 8LdYjk0bnejZEG0eriT19cLIXA0mXsYb
X-Proofpoint-GUID: 8LdYjk0bnejZEG0eriT19cLIXA0mXsYb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX22Oo/pmhLg65
 ljKfkPk65rLzYjgU34KrYAllayg3uXuf4ecZVboFaeGC/bNAP83z31kiKbAvnt8aY2q8393YJ42
 w34UMon1kkC19kQQrvLSHXgOrsqBAIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXy+Vs2X0jADsw
 d8bFJS2PfSa/Ac1tdbSKvtxUbneEDIV0L4r5sfCyFnDrD/ZUNI/M4Piqs0SC9HOEP4vZ1kxWEmP
 lryTzvkKd8ncZ41K4K6SPtAn6CwkDf7NQ5Y9Zycr+et+N4T7N6HKSn4bYHT5CTmSyaZ1SogNU1F
 ROYr+7aTV9sBHpm4MSF78nNd89pF91ErZsSyxGV3/LQOs+YhUxeJgbHzneKiFobAfptJ93O9SXm
 YMAevs3/tXumLMIZOGNXLX/RI77vbezldOstabxkLHAslGkzU65LO8ITdtcsLrgtlCojil57lUG
 kMlC7m65Q6byjYjRIQQhDKf0WYtcBahiqZOMgCVl9lIuV7MVHBlQWhijnkRKv4ZWvgK+G35XZWH
 9D15xbFsqHUb1H7ATYri+OBcIE8Ry8v4kc6uj0XT1sydsX4Ol9kcv/msRnN52XekXKWj+raq4nA
 WLnEkAHOILRZH7ron3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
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

On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > Make error handling vs refcnting paths easier by allowing a dma_fence t=
o
> > be annotated with __free(dma_fence).
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> Feel free to merge through drm-misc-next.

Thanks, I'd kinda like to land it via msm-next/fixes because of the
patches that depend on it

BR,
-R

> Thanks,
> Christian.
>
> > ---
> >  include/linux/dma-fence.h | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
> > index dd07d128adc3..93c04555495c 100644
> > --- a/include/linux/dma-fence.h
> > +++ b/include/linux/dma-fence.h
> > @@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *=
fence)
> >               kref_put(&fence->refcount, dma_fence_release);
> >  }
> >
> > +DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dm=
a_fence_put(_T))
> > +
> >  /**
> >   * dma_fence_get - increases refcount of the fence
> >   * @fence: fence to increase refcount of
>
