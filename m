Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E140606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hAeI8o0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Grp1Pj82
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80E3110E418;
	Sun, 27 Dec 2026 00:35:39 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 289B510E680
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:35:28 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BQNj5ZN538611
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:35:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=; b=hAeI8o0OIh8Ne+DI
 Rt6XxLaJqn2AvIX+4AYiANxjd4Xzgon89A7gDA4xhCnYESClLvKv+buGIrBTDacx
 DBSaPO8zKw61atehYYmb+hIX2Hz75DbV9iKOf9Zh2XpCdnGhVUxxWesxs0FvL/8Z
 SfTjhHTyt16HPmZ5UrypOsQlIrR7uJsK0j3WmcMP8u0NX/izr+4JOQkcFioNIG6O
 VEs9hW8UsmOb8dxb6eONqqKs5UE6J8b7POGSuLa721fB75FHBDri+IW+m/gmyd9L
 YrNRfaf9XDVAldwraN2npfK8IF96CGpfhOEZDfX1krbs2CXQz8G7QKxLfYxy862p
 0s/Vqw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns1krm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:35:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95302c86b9aso788113285a.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 16:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798331726; x=1798936526;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=;
 b=Grp1Pj82olK5AbnO1qQPgxU7a/syBP72Qo6tcwvNnJlraDexUWYgcutw37X0ZGN9Jg
 MaxoZhb/L1sJlp6gcjs4+n7Q6TTE+1BM0Ef5tjjrJFcUN6Iw5B6AnMg7mw8d73LIeR3d
 1xsKp+ri+BPduRocPnrNl13/kNpYUtIgPmQhWJtAz3bqOF/hlGrcIPWeVyKgtdUaZ0QC
 bcQ8R79gG7qIX3HimX2LtkHw5AxDEXMHmJja7LC8JFGJUPa0XYkQM/AOHOyCeury7WBg
 gRP6zTMrLKFnMJFIe5y5D9PgV0xrreif1tnNOKKJnwYiZqAXEz2G+7kC9tQYtEbvxfcm
 o+cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798331726; x=1798936526;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E4DbyeVBJCA9RqLRLgxFevbLVLl4fgXYsdJgiKD91lk=;
 b=QqoXtZNtuAfiYZCuP9kxVE9Gc2gUKoaSq1pcCzs4Ttwj399kgqL1k1S1vex+/chFHF
 3B2zlairtWBntv3QouXPZQLKF43UHG/1u+ZOOZGfS11E6/YgFQioj94xqDpD2yZt5NhQ
 51mlzcy1tRg8pxdSRqL8btLSWO+D5uM3cgmFSfmuEDQxLATaE9lh+DtFag95qTsV2FeP
 2FRHLpr/JwvXPKs3kxPrkztikWdW7IaDm29YBOy4ntOVfFxdnTKjaX6MrzHGtRrvcr0P
 vacoYk5EQB3MOO/Ggf3yO6IroWh34AfCqBkwg5/t8+NGQ30MCTDBMn9BY8IX4Fqv32vP
 Ih/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFO+YfI4QmU4BTVd+YngIhqVLSkq7I+CQVbNAMA8crRJcjVe/x6jVxtuXpfKNEZ9zyc3ASD36K6uug=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/alqXfMcx9T6iJLm+FbpigzZbfFEGZoxvYXhuR7wvnfkh9ug1
 RqnA4M9mXGL73hug6i2GbwG5wfIHtJyRqCkwnWa/vk4OcnHUVYVMhk21i2M4UGFqK9xM0vVz/x/
 +N6amw1ne7t16jrCtZ5eJalQaJQE+0NetXvEJ8jEWK1+OuFkPpL0zkLyA09Qqa71aCN7QPzo=
X-Gm-Gg: AZFdTZditcRZQe/FfmS3HXAFwBmuWYtGguUia3ztH+kSVQfdJzmMLUF1EuwcF1p7LDq
 HCPwVy6eQTlIlLnrUZYNsTQPjoQtpaQOgVTgDZZAtIBbxW1QqLVgEYES0O9hrPTloJpxIUCzUCd
 5GP6J57dg4gv8WdBDHGgFnVInJ5h/Y5S8ejrszpbQCHzwa1KvfKU1hYppvKsnrE8dVi4O32rMH/
 yNEIcKpGAOnoMK9dQObIQshzyoq4cH2h8fXX/VimQEayCFagT8bDkNZDz8JG1SuJzE1lkusWvcP
 QvWk0FqNsEI1ub3aT3mJ3zbaQVJY39dsbkjyJLcLNS+/04TgpgGNt2O4agHGsHMxl8ZacEokTK0
 q3pSCVZlF/ZQeBNyurTKfBQt7WtIeHAsCkSZBOYDa5CRCm1Q0ss2vlQAJsFn+zA7CbHjnr29yGA
 6ruCClxYL9ekSjKxpfhiUGv6dudih0MNXX1kQtg2WRksU+peh4WD5hPZZYznfiZR8PCwmooRtk
X-Received: by 2002:a05:620a:2848:b0:949:733e:ddd8 with SMTP id
 af79cd13be357-9562c0028cdmr2867885085a.54.1798331726109; 
 Sat, 26 Dec 2026 16:35:26 -0800 (PST)
X-Received: by 2002:a05:620a:2848:b0:949:733e:ddd8 with SMTP id
 af79cd13be357-9562c0028cdmr2867883085a.54.1798331725669; 
 Sat, 26 Dec 2026 16:35:25 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c954300282sm444541fa.21.2026.12.26.16.35.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:35:23 -0800 (PST)
Date: Sun, 27 Dec 2026 02:35:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>,
 Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
Message-ID: <a7v3n6acfbn5naj53tvg7ktfaqiwgvyg6xsmu3uh2foxfqjtbi@xlthwfvbnccr>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX5U9ZDxyPAbIb
 XljGRbCVOYTCsrmHmFYxrN6HUxrnQK/Cjj8HQHxCZQVSbdBAEY+d6dNT3Hc0MMq8F6M4Vc/SkaH
 Ke1d90ZSkYj5Ya698b3cmhB3vvDIJoc=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b305d4e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lmccq1kd3XM3FzZCTEUA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: xMazjRyUKHU5W3zF4sRoMUglV9GWKanm
X-Proofpoint-ORIG-GUID: xMazjRyUKHU5W3zF4sRoMUglV9GWKanm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX6O1mcc+KP3M6
 OO5os8w9hftc7DlZKs49oad/tbU8LGrKNYxuzxDYINEvoDODuc5gKuE0SK8udpP0CqJGGILM5x6
 Zo7U2jni1dvLMydy07AQqdY5Fh32olzRh1rrL3MMpyNYYShkh/fogMw6YMe6VBT7fxbPGMJX07k
 f22Jm49OJiUwI12zXbqhinAPAEwKgHo9lPxD1SZa7ZxTahPZXSVSMYJRb4qFxaYO21N4MGLv3xo
 tlkCd/5STktlFlKrIshWUfF+34cSh731jdQHb9cZDOxs2k3sWQxf3SoNhNGDqHedR3hrx5zfPT8
 4rId9IGG+LEnniF78cWBswGAtCbq6n4SrC4tZPvxcb9JwYJteVB2/bnMZjDGa3vermMnzvUNJsb
 PGbhT/T1p5oHdaRUmxsvwdVhIHR7fD6YyyyPweMzSiLlFJGcrdLgzJmJgDO7bxyL5urJAK4ZOGj
 XUx06vB34Ww30I+sbGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270001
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

On Sun, Dec 13, 2026 at 10:41:38PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away. Once a device is deleted, iommu_deinit_device()
> frees its IOMMU domain and clears its dma_iommu flag, so the later
> dma_free_coherent() is handed a freed device:
> 
>   Unable to handle kernel paging request at virtual address 0000d4d5dddf6748
>   ...
>   CPU: 7 UID: 0 PID: 735 Comm: cdsprpcd ...
>   pc : dma_free_attrs+0xbc/0xfc
>   lr : dma_free_attrs+0x50/0xfc
>   Call trace:
>    dma_free_attrs+0xbc/0xfc (P)
>    fastrpc_release+0x28/0x40 [fastrpc]
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    fput_close_sync+0x40/0x100
>    __arm64_sys_close+0x38/0x7c
> 
> A reference on the device would not help, as the IOMMU domain goes away
> at device_del() regardless, and the buffers can't be freed at channel
> removal either, as userspace may still have them mapped.
> 
> Keep the compute-cb devices for as long as the module is loaded instead.
> Create them without a parent, so that they don't hang off the rpmsg
> device, reuse them on a later probe of the channel, and only invalidate
> the sessions on removal. Destroy them at module exit, by which time the
> exported dma-bufs and open fastrpc files, which pin the module, are all
> gone. A device that failed DMA/IOMMU configuration is still destroyed
> straight away, as nothing can have used it.
> 
> The issue is seen on Nord Ride by crashing a CDSP while cdsprpcd holds
> a fastrpc dma-buf.
> 
> Loïc Minier found that it also fixes SoC resets on ADSP recovery on the
> Glymur CRD with v7.4-rc6. fastrpc_rpmsg_remove() runs before the remote
> processor is stopped, so destroying the compute-cb devices tears down
> their IOMMU domains while the DSP may still be accessing them.
> 
> The change builds on the driver creating the compute-cb devices itself,
> so it depends on "misc: fastrpc: iterate CB nodes manually instead of
> of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
> creation to the driver", both queued for v7.5.
> 
> Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
> Cc: stable@vger.kernel.org
> Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210
> Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/misc/fastrpc.c | 77 ++++++++++++++++++++++++++++--------------
>  1 file changed, 52 insertions(+), 25 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> # SM8150 HDK

-- 
With best wishes
Dmitry
