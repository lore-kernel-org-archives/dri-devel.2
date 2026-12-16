Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D47606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxMa8XUZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD561112914;
	Wed, 16 Dec 2026 13:51:47 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77A1E11292F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:51:36 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbf17900149
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=; b=QU
 EAk5ywDeUJYAOoo533cC+eLIpGNb8Ze0RAZ0bedcceeIOXRkSmmCZNUPyrWG5/s0
 KI9LFcrlsWAw/nl1UxOqyuuY4EvsM5zQQh44wTd58cflMwLbbq/Pymz+X5S08QUk
 PZaHIWnjk36ggSaxYaNzbubS+VEFTs9DR8xcfTzki0jaCia4JGQG1Jq98kIzN00c
 PcJ4msPMiC6WUINQ1cNjdw/PMglkGWB/w7ID2WNViLrM/vIXzI911GLMcQ95cbrW
 j9aYmwek8JH8NKoqkK/yewD4ZKgrCbvQRtpj93+c4v7ThumDV4h+3NbQPCPK5atD
 kPHxYC+MMO+U6ujlBz6g==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t3qj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-72052d56fbbso691658eaf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:51:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429095; cv=none;
 d=google.com; s=arc-20260327;
 b=hB6b5kOxehFZU0P9AW2YdpRYl790UpghGZuuw+QmkFeCqLtgwvfus5Fsxiqyd9pDYw
 b2miS5roALxyWG626UWBcq9pL+s4yiEHF6jwXdmSW23UxklRl9ohE+w/eYlEiuEPv3GK
 ufTBdUdIDooXsPSi51+L24fhMa3I4HyEQnqzd4Zm0NN0anOS/mOQU9+zo1xHsIIQDbjC
 NSL6sJ+9m9kYPGnCJZ+jIpTnCiXofx7UOd2CT6zGWr/lmDS6JryY4l6XxaGap6emsEVm
 ltXwrcmEWyEYANo0H09g71VWaALP806Z8goKPLpjDus4RgnotpheKXXLmnSNv3pV8h0j
 ZW2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
 fh=+YHTkqUlN65PMZw5FHNVgGNhSrdYRjECYPp2pXJWvrQ=;
 b=RSSqWo/UqDv49EqaQ6OfK2vM5qIbFoYhl11xVGKuV4xHAdvtKhrUxm168KGOj7Gr5u
 y4TUs0IzObIxY5UL28h+vhWtdmcpIoTUZm/PA6L7h/Ku/G/ox+Tp/fLgn57pNFEkS7MU
 0Yy7yZ/jvc4B1lwNA3c48np6i2TYmjjtog9bDltX6MidGndgOJjV55jZsXah2vT9EBer
 cTVR02ZQHYyp4s02FhsvfsU/6iAo/EKGrm6+/3LSv2IgzUsqP9xJInADaFbo9RxKSGVt
 U16OdW1aZXq0/UaY8ZykqVG0dQFowanFmvdLzEDvGCRZS5Ipylql2PWW//K+X3bm9eUI
 1G0w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797429095; x=1798033895;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
 b=XxMa8XUZgW54S3x+gfzY4pD9Qzq4jeoD57Hz3i7DT/sX1qkN+2Va4ea0yfIQWhun/z
 63MN5eDCtT4DrOMMd+6rGovnXDnAru6tNuG7rzlr0mcAXoiQsUFm4hNK8SDEVatCL2sf
 c8fBk9OgMc7ZIGxRNVBzQsJqY3JJTB0ZBQl0Vw/d7Qtjfsi46h/QAelbwpfftqX0J6mr
 FRevT/0YMPPlzUf02x/EPnBhkPyYJDHvnCVU3nS9qRmBmGo49BS8VU4dHMM7Xhij5aFV
 Fy7lzeyuAOJaWwm3L/39M7knVvBH9FnJ/mfigVkk6au2CgbjNnyqS1l1Cts0kS7CQEYW
 euDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429095; x=1798033895;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
 b=CAUb++ecFfBdpUdfupj8t5FJMW4SFQ7c7LcECkt/2s4b8CfzhnkAuG3XVPeAmsMHVh
 jkRka2FZZu9wMuOkIohV6+CYTbxxSOya1oLc/2w35SxtQjkLaiRgqcad+i9/vi9ebqgM
 khDKpvXz/6YoRTt3FFfHHrF9Ct8ILCboQA+241ycHuJIMV6WwJrvsyOuuVpggjT6mH4+
 Um6vwlU+mjE7Ry+j1aeHS7eJNKTOiAQ4L3BYQBOCIBhSZbFfowB+kbTDh4FHSAhEw6z0
 dX3bGeYRsTFuTB0sKsh3oxMErkEZkW7klVnCyChXRWojLQlrENdgWKxmFfNGMu4VmgCF
 cbKg==
X-Gm-Message-State: AB4q+uFC2lyIvp9szKDVKNvhhFpxI6nJejuFhKiNw2OWGlpk4/MAJ1XO
 mwLIbMmvMijN6XfjuaOeVAKYHWtBLejFgqhpvqCvKwGh94Pvx1wYANF5floi3tUL7DfMMtJrRJg
 2/0z6ojl272CJgoXsn/ZupW+ddXprpqZCxWh9RcTY+uqK+iWgz1a1t4j+wVSyTdAVL+haVpNjpf
 OHRrKh2WTHN/Ru5mY/pUMpJBWcGNEsJa1fjlBWsUT9HVo6jg==
X-Gm-Gg: AZFdTZeQna7TwxG2RuMeqTJuxZfomGDjfmyaKizhtSFZGBbILbYaWCZ8ESEeMP6VVml
 QypmSWk5194IJyGy+tjiYYqS5jxxuBb5njP9gWVLgT0QGEcHIe4YLaBKCCuDVZMlgfBNsp1gVOQ
 I3voPd+Q8ri48wkqGYSa7XqPsdJqRHAgvm1vBj/HOx5/p8GOVEQhI2aKvKY/DJcvQlfjvKpW2dS
 81M8iUSfBTYtYGwT5e/jIjRHv3Ucq0V
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id
 006d021491bc7-71f5c9e12d0mr1590787eaf.4.1797429094709; 
 Wed, 16 Dec 2026 05:51:34 -0800 (PST)
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id
 006d021491bc7-71f5c9e12d0mr1590769eaf.4.1797429094204; Wed, 16 Dec 2026
 05:51:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
 <20261216104355.707-1-arpe1618@gmail.com>
In-Reply-To: <20261216104355.707-1-arpe1618@gmail.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:51:23 -0800
X-Gm-Features: Aa3M54pGMqoP0xFufxKWh_ue8ujMEayAtlnp7kf2em3yh_rltHxSayBgnPc94Xo
Message-ID: <CACSVV00+s3m5=phLTiuQ+0Yz4DZY33Ghq6Z-2UJ3qFuEgBx=cg@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX88N4iaSgO2Kn
 Lfeaue9smaAt3/M9O8tHaCGeet/fuPXCv6PXQhOtZL2L300JlXUH8ja1AhSA1mUBND9YQdrDo/C
 O5YU5YDNtlO5immpdEhOULfVtdwXI0G3UOiyOfEzQvx8fA+CZBXr5LS5HKvFze+StmuQ/Dhw4yr
 TGyxm+0lbETAyAwGCH8md7AOO+pM6Lh+9wxUbTXeD3pZPyPbeOq0DdFfzGSesimhE3k3+bgJMOc
 ZPgAlmQJN8GPGr12hWWAUCvU3lbuWIbLMVFow1EdRHv4+zRWa7kCWM022T4kZ/1Ayztivh/ejoV
 hck/CTzhTfh/w8Mlk0uAEB4lqJpIZYlwWJJ6UlaiH81bERz1w1I62HRZc2+dB39RQdqSfM6B1F2
 gVFb3F4EaFVJdPqbinChN5T/gVOxQl8FzrST5ilXHqv/1SvCR7cJagykZkzntIX3ojUNX/H9thn
 2uyT53q8K4MC4T3nnQA==
X-Proofpoint-ORIG-GUID: gPu3xH_u9KSeLnVt9_4PzVVlFaA1Dymu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+6yJ0lDzjo3Z
 O5BHxqQOSBdO2JnDoQ0LaWR3B7q/gO4ISm1vwcJ3483dpxiavSHMkAsI+tPmOtd217pob+THIWG
 AhWm8PStpj2Vh6w0XKcYt97MjDXBUko=
X-Proofpoint-GUID: gPu3xH_u9KSeLnVt9_4PzVVlFaA1Dymu
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b229767 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=mzJJ3WDu3cm1Qpe4F6oA:9 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 2:44=E2=80=AFAM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wr=
ote:
> > It would be kinda nice to have a singleton "already signaled fence"
> > that we could plug in here instead of using NULL as an "already
> > signaled" value..
>
> dma_fence_get_stub() returns one: a reference to a static fence that
> is already signaled.
>
> If msm_vma_job_free() put the stub in map_fence instead of NULL, the
> remap would copy it to prev/next as it does now, and
> vm_bind_job_attach_fences() would leave them alone. Only VMAs created
> by the job itself would then have a NULL map_fence. The check in
> msm_vma_job_run() needs no change, since the stub is signaled.

Ahh, that is exactly what I was looking for

BR,
-R
