Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DA0606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bf0eIPIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kDkGmEzf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40B9E10E29A;
	Fri, 18 Dec 2026 07:09:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B242D10E29A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:09:03 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3cHuL2106984
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:09:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=; b=bf0eIPIL5VX1YdX5
 vzR/ieHTIICLid80d8fH0YbMRFW5obbN7+VGKaeOi4nb4qJI690A9PWAyX9vxv0B
 +LErz2lw9Phsvhtb24TwpBaKhhcxo8jWAKUBEvIzCcRLvh1a6P5l/oMb7mb1RHLr
 ks0a7r9n/r+SO0RY8sR869qRquJGAHyde/yWBDMgdRN0NJcXK3liJnqsicJLhK5H
 dk7oQaF96FdAGf+cP/Y8NzV88c/38nlvcTjN6mX59KthBOEWZkmn71RURJ8DOtx0
 URQxE9sjpPjvgRWOCyIXNNsgs5e7zsx69RP1Dlv1qZi+KKijdvR+jxh8naFwNGlo
 /J7hbg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882bgc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:09:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b93133b79cso1291206a91.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797577740; x=1798182540;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
 b=kDkGmEzfjGtSKHB7p75+JATawkPws9+eY9tMcx+WvRrI8XEKQwAF4z1lie2laEZ8Mh
 s/NEMD5Sn0u99PYet3w319nF3Ui/lBgyw1iVTzs0lt1Kk5fiOc5qVaWdM7GnRqW0Nv7n
 baIlZnQol0+9kSFyx+aYOQjyfc5WLr7Ou+xqI8MTHpdgtBaZyj7wJYCr3YJzq/itEzlf
 mcA1f1ugszIuUfoe8XOLlQdFmNy6O4fmXL5ZaLMA41CV9N/oMKlR6q9b75HSC8uAr+E6
 DwNJc/JeOCPiOZfRSh9xgHO76PjfbXGOK5YAI2tYLnZ+xxpYUDkOua170V4GcfVKxDfE
 Tz5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797577740; x=1798182540;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QC3dvqnpnlcADyx84B6hV2C33ddqmyrewpY9AxK3mQI=;
 b=pVev4krTRR+Cis0kw2hw8z228aRvQw4kWOJWJgMa3s6AD8R8WaCoph3tM+jPiJCDsW
 roO3B7zJDDU2M+3HaHagvNSpHQ33r4KQ1PoeX/FTPNIce/lHpU6l+dh/pZQjpCbLko3y
 /85RHphLQg13lCFWX1+vilmaepfkODoIW98u+D6gaCaeATGT0p6MkPxIbCjUQ66yefNh
 8emf2oy/NznXDfi6xwsxV/VlSs1r1UY3D4g+XlgZpCHkSi5wOhV+48mdAnvexqT0ICq4
 Phk2e7rXtOqskCQJJqi6HDP5Evuq6+24fDJc06gB9PqBHDgJDtwyvcDgLHL7rtM90FQi
 eT1g==
X-Gm-Message-State: AB4q+uHeNKQNNwAItpSof5Q5jnR/cILY3PJ7SaGbtzPYLxYb66gk5dbx
 ypPL4xZv1+wEb6ukXCtfGcWT+UUaxBrVQ9RbFG+CSCsdGyCYhLf5U6oeCwDptEFONT0Sd+VR5MZ
 ICWMqcZqNuQm1ZHejwJI75uPnP+y+RQ62L+yhNQDm76kCZ/0EjBmXi2yugIuknqKx2VpuY8s=
X-Gm-Gg: AZFdTZegM6UDGwG2qxxW7K8OV8egiTaKjb1WMm4GFOA5HjbFFEhyJ+g7Nhy/jds+wNG
 3ApzjvLP9zG/5GIOZA809OZ698QCdHQYADjOuRpGDfiJON1u/GxgLBzlVt99H1lOb4QnelVriZl
 5YFYnu6sl2PxbW1mdIW1HpDmhW2ZvAcrQYHuUIGpaQRR8FBtSUGmcQ4Xh6v6dBFjDZwrQPJ682B
 pfszNDFxKTdrK4xYrKq+/LnXnCAV5PxSBreydbGsV42VqbAMOeiV3PXAGYUeTbt6ImquiRajXHD
 axGTaC9NpXTCkt+N2MwzfulsY0sYmUiIzk9wC5gqx7NZja/XzjhhGPYWYncD8oxl9r6NM7S8jtR
 eeZNF7FI/4HvUZ6rbfYTcBIXkorxCZpMheuedNjtHEM0iITPrjHNbPxdpyxT0oZQ4/NJRhKJXkU
 3zHfnF/Jl9
X-Received: by 2002:a17:90b:280b:b0:3b9:90f1:d78f with SMTP id
 98e67ed59e1d1-3b990f1f37amr1071435a91.29.1797577740357; 
 Thu, 17 Dec 2026 23:09:00 -0800 (PST)
X-Received: by 2002:a17:90b:280b:b0:3b9:90f1:d78f with SMTP id
 98e67ed59e1d1-3b990f1f37amr1071415a91.29.1797577739818; 
 Thu, 17 Dec 2026 23:08:59 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db5590bsm1277661a91.4.2026.12.17.23.08.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:08:59 -0800 (PST)
Date: Fri, 18 Dec 2026 12:38:54 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v20 1/2] dt-bindings: bridge: Add Lontium LT9611C(EX/UXD)
 MIPI DSI to HDMI driver
Message-ID: <ayTcBptlxKLLIdDs@hu-mdsor-hyd.qualcomm.com>
References: <20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com>
 <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
 <sashiko-outbox-242642@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-242642@kernel.org>
X-Proofpoint-ORIG-GUID: mPI7sr4XHTch1a-R63bzX9vBe2H9bcSc
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24dc0d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Kz8-B0t5AAAA:8
 a=lzITZMs6j1ye8EzRMbwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX8jAn6JU6LF82
 U1zP+r+ljR29NMTU5eLSopsUt1JZQLus2fRXxQKjr9f8o1EYO4/lbTYFfG2Ur1sqgffIfdCsHWr
 UzEStaP83X/tisqXdZCfWw7qjibGIejLLQUtxGGw2+jIOo+NvCPkarl3yzmRFEPL/1zA4egVgPu
 jZyoY9mhJxcfNP6kFMyoVoYBLmb0aZ2vQ6nYcXvMIhZ0YrF/HNMgCh12+cytkJa/i1dULeT7rh4
 Re8s7AGmG2EU3Kdtq+ITMJ/uGGU6hDpE/NUWOjB48gMtneytmPxZpG1ZMc8V4CDNj5E35V6NCsa
 FjHOZmes3Fs7SCyjo21tUjr5A7qMHiamxGRRpmSagIZTDvvuwWBnCyzwSbantMW5465+Wx7ZXOn
 mLqdkSIv6mqKJEs4eJJPvoVnU2h/qDxVKYmDaoQtluQF8kWgOsUEXBT7w1Pab4yzaQgaoMYp3MC
 e3V7HPCF68D4liZTc3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX4LNiobTvqMax
 GtkKGAI2jVUUBkctHMo8yEM1IlNxZ8SLanoqFs5mkmvAIWnaQ/3Mo0Nk7JWZl15deJj81fmztuW
 yhQ1VLrf/mXa1i/Fhvk/x2JaHuIWgPk=
X-Proofpoint-GUID: mPI7sr4XHTch1a-R63bzX9vBe2H9bcSc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:52:42AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: bridge: commit subject inaccurately states it adds
>   a driver
> --
> 
> commit 9f4b0267a00ae08ae9a20dbc6682121a445c4baa
> Author: Sunyun Yang <syyang@lontium.com>
> 
> dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> This commit adds the lontium,lt9611c, lontium,lt9611ex, and
> lontium,lt9611uxd compatible strings to the LT9611 device tree binding
> schema and disallows port@1 on the single-port LT9611C variant.
> 
> > dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> [Severity: Low]
> This isn't a bug, but the subject says this patch adds a driver when it
> only updates the device tree binding schema to document new LT9611
> hardware variants (and commits for this file normally use the
> "dt-bindings: display: bridge:" prefix).
It is ok.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com?part=1
