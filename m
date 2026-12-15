Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F21606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ppAIPtTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSFqYP0m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52D3D10E14E;
	Tue, 15 Dec 2026 05:38:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A7E210E51E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:38:08 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GDXd2932265
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=c8WyI2d/2EMP7fPGyGySpiwY
 jJmyJCBWpuWWKwVhvhU=; b=ppAIPtTydQarIucoY3UuB67xAdww9efC6fXCeJ8J
 d8o2kOUQLG5ul98x2n3F4r5caefDrPy0RcSMq6TLzrr+vhk2ztXhbOdgkaF/wbCp
 A0vp2rmJ9t43dVVz43Y8DWJwb0HVNgjgvMGCsu4Qo5tgMQk3qzvdCEY9zcJvivx/
 JZTN3iysBQhLe5sgAMPLF/jIMEMvc86ywoSOwsIS4tAQI5heoTcO25kmfbgG/aqh
 quhxfCSPIuIBMq8IUg30+59ERaec/W7iJFk094WJiVP+653XdyaKFSX1MKu1r0Sk
 kJVueT1KpySQkqGL+8d2oG6en5S9HQCINJihYnDpCHrTaQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50ecf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:38:07 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-990aa76e3daso50020241.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:38:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797313086; cv=none;
 d=google.com; s=arc-20260327;
 b=fUealMYo41Vdh2FTpzHzclEnNYfPnnvGqgWJvcrb3LxwMpaq0O3saertjiZwCsOu3s
 /GBNZqbUDJoXvOIYhV0N5uNa3KXtg6LQmvVUkT8RWlPp79sK+SJJi2Vh9SIVDZNVGgoj
 qwndvM9sOfmcIGJ4FK6VXYbmJYciu6QpmEQHX/sRx7y4Ho7TcppI5jcB1UM942U2PUjY
 b2GwGDve2j53IGIhJdE1va+Doaa+hLmnrnSnsPqknCpm2CFZ1sR67hdHCDXp1ldx0saP
 UeV0pgxuavaSZdYAdoVQAIuEnoRbToP0EHUUYyJ6FjKNvKsKb1/WWuZxbyPhY4kYYEF/
 wmgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=c8WyI2d/2EMP7fPGyGySpiwYjJmyJCBWpuWWKwVhvhU=;
 fh=o8VX5dCgQ/ITqe9/Qc4dC3JelGhzHDT+qbcAOy5rxVs=;
 b=EiyYGw9svK8yDNV+6CBIaTYWaqDgsTpxia2L/6e2ytHTXl8xgldfr4khNfVcDY4VjI
 UYuOv9E5dk5QNYlUxYSh9cjTk+/JlSbbKebu+hFXDZPNSVu56S07Zc1Vc4FKRCdLQoge
 u+HFVTQ+GWcXqX+wKn5ND753tA5aF5nld6EiuIe4XF0LhV6RJXWGyzzdWJPfnHsSJL4Y
 tMyifPp7KwQshVVf4Jmjt3Gf5y6o83uumUxFFiUydrF2jCA9tC9ScJYBZhvK3edRhl6b
 fKwmqoWYukm8F4GXQFl3rp18PexF260U3xLcFtTilSfPE3sDxZVuTSiPHc6KXhbfgNqT
 FV7A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797313086; x=1797917886;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=c8WyI2d/2EMP7fPGyGySpiwYjJmyJCBWpuWWKwVhvhU=;
 b=KSFqYP0mINuYVNHU/iOOVApzz2Xqa7W/IU9MGdQnz2emkRa3Q156xNAembjEFB3zwf
 no/iGFKCQ5aBUvSPlWg40jslfEUjrr4VWThwBMQgy5RswkrAdJi2KjmspT79LQOdigpn
 rEM9ANZZ3kFLKnT2krfdfV7QFjcoLgSBV+eSyP5+WBfwxJ4gs+RvMm93i3mEfmZyRZIO
 stmK70ZudGtkRQETcoftj0z/wLWBK5+lE3QW4OZl7q84pCiT9Wfzo1pB1nMIAMFvjQTl
 e5XjvT0RyJMHQHC8ADQpdIXgGzvXWnRYh82BPdifZGAq6ewrILtlZmRN/2wLEmJXYcTf
 7jVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797313086; x=1797917886;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=c8WyI2d/2EMP7fPGyGySpiwYjJmyJCBWpuWWKwVhvhU=;
 b=W+0DXmUX9+X/O+aA6xK5g8Fyq4MK/vhfW0OTRC0Ah3a19DdDVzNaawScriWnCxwI4U
 vg1iTmuvu1OorJqc1MP9kmRy+nbLh3Rs0W/Kt/bB0zDjZmaAMqfRPyt9BRC5oCEsmUtb
 LwpNECegJCpSKt2B2E0HXXSZ7BUY6vMpL8nLkDT80H06rU+p3ChFq5q4jSdmq6cvl5Gv
 MLYOT17M0VM8QqKOo0oiPn3Ol4IZ+Cd71YP5qcq/+VNsl62Za6BB5qKctGCSZlcTkVtc
 EDQaT8XgUJGCJqGnNpE3b7SFUfb9IKCcoA7Jdpv1f16gkkhvZe97c3A5nwQXGcY17McA
 AYjg==
X-Forwarded-Encrypted: i=1;
 AL+hErEulYyryHgEfhz0Ws1ElqCZlyG5t71N96gYFnYTpnLP3Gi5lMvQfMSTnQ1glA6LNuxV6FRmyPnZcCg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjfl+TxZeRM+gghHcmjEZANN8ztj1mdJwG4Dxs1OBO5/DrBjHG
 iMXM7QRgOjaJwCOQ80+3QRA9WCEeW2HpmP9qN1GiiT0HeNwUk4bt7mC9xJmZvVX9Up36Irl4/IZ
 OAxFbIjKsk+7y2k7JhJNwhML9dSuq0pi2lJG9J/iB5636RYf84umK1oZiYMq2sgwrmny/bFbG00
 9Go3kYBJRnsAhKMn9qA5DF6/uKUE5f8jocEejrv85eNP5mFQ==
X-Gm-Gg: AZFdTZdIpcnzKrTjbDYMuGmHIv9KfAMHEAI41bGWKGSZGtONIOyMbdWuHyqaTAin8Vr
 wpJ8P4aSCB++9gPyq8MeA2klV2on3N/6RBXsrudyXbqZrQhlrUHGLlERdSdDFUYcdtwzAmtmIh/
 DGrtghSxmRPiOidK8WU24UmdmpOjUE72r1TaVa6E3QNAnaBMl2vGjRpevr
X-Received: by 2002:a05:6102:290e:b0:7c1:5862:a97c with SMTP id
 ada2fe7eead31-7dbbf55172amr258848137.37.1797313086502; 
 Mon, 14 Dec 2026 21:38:06 -0800 (PST)
X-Received: by 2002:a05:6102:290e:b0:7c1:5862:a97c with SMTP id
 ada2fe7eead31-7dbbf55172amr258840137.37.1797313086066; Mon, 14 Dec 2026
 21:38:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260602112842.252279-1-tzimmermann@suse.de>
 <1712a4ee-fc93-481f-bdf8-524cbc089509@suse.de>
 <PH3PPFAB42632359023939A8C7E4976CF94E0102@PH3PPFAB4263235.namprd11.prod.outlook.com>
In-Reply-To: <PH3PPFAB42632359023939A8C7E4976CF94E0102@PH3PPFAB4263235.namprd11.prod.outlook.com>
From: Rajat Gupta <rajat.gupta@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 23:37:57 -0600
X-Gm-Features: Aa3M54p6tB7neHude489NlJCqbBjGaIehDwqGLemI4WswP5acv7qD0G5H9fKxGo
Message-ID: <CAPzeRDZH-cv+QV4dF9fDadBYuogAApFYwnFnjaKRab3AAfAzEg@mail.gmail.com>
Subject: Re: [PATCH] drm/dumb-buffer: Drop buffer-size limits for now
To: "Saarinen, Jani" <jani.saarinen@intel.com>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, jani.nikula@linux.intel.com,
 Simona Vetter <simona@ffwll.ch>, airlied@gmail.com, mripard@kernel.org,
 maarten.lankhorst@linux.intel.com, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000000ba2ec0662a59087"
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20d23f cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=dKDePCda4tGPJaQkPisA:9 a=QEXdDO2ut3YA:10
 a=sNNqUJEcvlrkj4uSoYwA:9 a=XFneWW0OLoiXteQt:21 a=lqcHg5cX4UMA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX8vw8DIXE+rkd
 43KB7/Qt8gpEfnJK0XtfvRSUzrL0f2LjkqEauFu6CUWf0rWfQFnD9oJVhzrVLjC9+tGRuTutQU8
 mX8D7keY+WTEwvtPTUAbCHKmrYvs9uiee8hs5VsIVIBFH5RxmuhywBVtN9lclQVfY3G8aJ7Azhp
 lMOf4RKDJB3gMHK5PIwZobGxXbcqtnTEFB+ZiyRfZXm82eJm0hVEKuUyXaUI+av74I4OA1d2i4v
 BbRf3mhuUHAdkFF34swlsjzou5VwBjWjC0SMI7RiWsxrY+39ffkhK8lszAnoaPM7byX7IC/FMVJ
 vSaXttb3Ne/BV9tLS9vTtJ4dRuYikOewoDvNZs+yncQPSg3CZxBL4W3RCL8wiNed/veJBQSC6yK
 LTVBO4qPW/DBq3c4w5mF5sKWIcWl393EwNTfSk93fKyYumSt9pcfzlpfo8j6JIfQMw/om5kXor4
 rxYOIrn/ZGu1NEZfyQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMiBTYWx0ZWRfX87vNNhv5MyQR
 jRL+M5An1tLIsG6ggmq9FQlirJwak+dHkoHMZCVMVAWMC6/RPc4MX5T4AwBylWo8UX9C5v9+4v9
 q+gFrNY6Yyr7VAkLXU+iys/W/rbOMV4=
X-Proofpoint-ORIG-GUID: _RaU8pVXWeVDLfsoU1WfIkoFUIcbNF07
X-Proofpoint-GUID: _RaU8pVXWeVDLfsoU1WfIkoFUIcbNF07
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150022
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000ba2ec0662a59087
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello!

Was there a CVE number assigned to this fix?

Thanks,
Rajat

On Thu, Jun 4, 2026, 6:42=E2=80=AFAM Saarinen, Jani <jani.saarinen@intel.co=
m> wrote:

> Hi,
> > -----Original Message-----
> > From: Thomas Zimmermann <tzimmermann@suse.de>
> > Sent: Thursday, 4 June 2026 9.06
> > To: rajat.gupta@oss.qualcomm.com; jani.nikula@linux.intel.com; Saarinen=
,
> > Jani <jani.saarinen@intel.com>; simona@ffwll.ch; airlied@gmail.com;
> > mripard@kernel.org; maarten.lankhorst@linux.intel.com
> > Cc: dri-devel@lists.freedesktop.org; intel-gfx@lists.freedesktop.org;
> intel-
> > xe@lists.freedesktop.org
> > Subject: Re: [PATCH] drm/dumb-buffer: Drop buffer-size limits for now
> >
> > Merged into drm-misc-fixes
>
> Thanks.
>
> Br,
> Jani
>

--0000000000000ba2ec0662a59087
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello!<div dir=3D"auto"><br></div><div dir=3D"auto">Was t=
here a CVE number assigned to this fix?</div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">Thanks,</div><div dir=3D"auto">Rajat</div></div><br><div cl=
ass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_a=
ttr">On Thu, Jun 4, 2026, 6:42=E2=80=AFAM Saarinen, Jani &lt;<a href=3D"mai=
lto:jani.saarinen@intel.com">jani.saarinen@intel.com</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">Hi, <br>
&gt; -----Original Message-----<br>
&gt; From: Thomas Zimmermann &lt;<a href=3D"mailto:tzimmermann@suse.de" tar=
get=3D"_blank" rel=3D"noreferrer">tzimmermann@suse.de</a>&gt;<br>
&gt; Sent: Thursday, 4 June 2026 9.06<br>
&gt; To: <a href=3D"mailto:rajat.gupta@oss.qualcomm.com" target=3D"_blank" =
rel=3D"noreferrer">rajat.gupta@oss.qualcomm.com</a>; <a href=3D"mailto:jani=
.nikula@linux.intel.com" target=3D"_blank" rel=3D"noreferrer">jani.nikula@l=
inux.intel.com</a>; Saarinen,<br>
&gt; Jani &lt;<a href=3D"mailto:jani.saarinen@intel.com" target=3D"_blank" =
rel=3D"noreferrer">jani.saarinen@intel.com</a>&gt;; <a href=3D"mailto:simon=
a@ffwll.ch" target=3D"_blank" rel=3D"noreferrer">simona@ffwll.ch</a>; <a hr=
ef=3D"mailto:airlied@gmail.com" target=3D"_blank" rel=3D"noreferrer">airlie=
d@gmail.com</a>;<br>
&gt; <a href=3D"mailto:mripard@kernel.org" target=3D"_blank" rel=3D"norefer=
rer">mripard@kernel.org</a>; <a href=3D"mailto:maarten.lankhorst@linux.inte=
l.com" target=3D"_blank" rel=3D"noreferrer">maarten.lankhorst@linux.intel.c=
om</a><br>
&gt; Cc: <a href=3D"mailto:dri-devel@lists.freedesktop.org" target=3D"_blan=
k" rel=3D"noreferrer">dri-devel@lists.freedesktop.org</a>; <a href=3D"mailt=
o:intel-gfx@lists.freedesktop.org" target=3D"_blank" rel=3D"noreferrer">int=
el-gfx@lists.freedesktop.org</a>; intel-<br>
&gt; <a href=3D"mailto:xe@lists.freedesktop.org" target=3D"_blank" rel=3D"n=
oreferrer">xe@lists.freedesktop.org</a><br>
&gt; Subject: Re: [PATCH] drm/dumb-buffer: Drop buffer-size limits for now<=
br>
&gt; <br>
&gt; Merged into drm-misc-fixes<br>
<br>
Thanks. <br>
<br>
Br,<br>
Jani<br>
</blockquote></div>

--0000000000000ba2ec0662a59087--
