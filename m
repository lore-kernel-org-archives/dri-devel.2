Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF88606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WQqfufIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBD3D10E491;
	Thu, 17 Dec 2026 10:08:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42E8A10E491
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:07:52 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH9MwNX172396
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=zP6jpxqVkqN5ENUEavkfyC2l
 oqF06d56JslS2gcK6lI=; b=cj9Uv6xcP7q9QFuIYCEp7rek9Sl+Br0ozOfda8Su
 KDxJ6o9ijbd8+5DM+WSMauaEmfolxqGz4flkdoE/cTFuA4aldmeqJKvXcmTBSJJ/
 i136yD84aZ5eFMON+dPrKkIHsWhgP0vuU9bzr7qY5cMaJHHUZBR5AMBkRNclmDtT
 upx2hobmoiM3jynQCAl2yIct5FIl7J/89Er1WZkN5IHFAKm8k4wMo51wG+a1I656
 LRyv+Sh5DY7P0sYTK7MvVFt4/1ALPA4YXjeAc6dE2n9KzNsZFoiWkimAwq1N8shf
 idx+L+TIIwuzPmKaYssCSyVsGtNcJIn4OMn/ixN1MnUG9g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rme8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:07:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f26dd2165so181737385a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502071; x=1798106871;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
 b=WQqfufIKDcN+sKsN1HQp8noh5Nv/uKDi+wgXwzOiHjxGq9mp+XZtbKpc7Ng2YVvPHp
 A+d5PijAEZZwg+x7igvAsgEp1hO1TCaA+oTAK9x0zrlpQYnTGsTL3AzrIxVO1NHmpX0N
 qNZGqvVJBCJ0mOt7srNRgtAsNpSmaPBO6mZ3ji80Mf9xhXjdyPXZpnf/g2O7Ydx9W0dR
 sn9NWCQUg4AlPu1zRb+WDQtXFyMZmnIVpv8/nj5URr1e0UVpXBh+E7CJefyyidtTcVux
 DrF5WqDy3lRMildgPU0hnHxHjgMG4M4x3ocp4Izu5mT2dHxkf8Jaw/0U45uesdni/OH0
 ccwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502071; x=1798106871;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
 b=yv99kWbdNhF0Q9YzOUBTn9G1qlobhUoimXTMrYSt1fVsyAoMUgnL1gN3lJNLC1wrC6
 EYVjKGftzWPhKUHaiI3eVAE6K5oea/pCRkD+pBQWP6YDDOrmYnTMhLJV54fURoPplExu
 V+y1/RUzHVbbilMvFAKLAkZk/sKaMTvlkwQ5m0tU6IwPo5tlfmdlExsW4929s6rw62Nu
 GoD3/KAIBz3mBGxHfgBY81QqKv1rgJL1+VPkCoYIafPutkNivNN6QurYYE9hCoNUEsm9
 ffWoyIAbNeJrONkDDVxaQ0z88AJmMXPpoADWJfGFYA+CPTC09t+7QfcxHsJHBWENp0L/
 4sFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEw/hyLAO9penOfuUIP5vFtb1gID4BSNV1dOpX7CWii2yvui4ZUpOJ710MmLjLnTYwGPPnke6DO1kQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFT5O3quLCKcPyOh7AE9DPu5Sn0CSrYhj6xhkescKlJmw9Z9uos
 zw9G0fFLRjyjdK0aLeZacsp/sX/Lstm6wffWccFSocscDeAb4gNZmfo+TTzT2BPoOhnEvBHJA7z
 X5xkCvowIijzfrShydvopAtNTI7GecI9LhZkAPrr0Sv2OqQIrsN4BjrkR+4CghfEKb0+sLgQ=
X-Gm-Gg: AZFdTZdlepiudVxJMAWHYy/A9ZYAjDnbBCfUrshHPBkSU4EdEEW+I4arrfeHjqTgIOv
 DTa29BsgKG2K7ZCpHhHUzhsc/aHftlLY8JLzvXsLNllWEBKVMtpy9KRCmjwvePpoL5fA0/f7Aox
 f4xCwxG/JHsfc/uPOj6jBgLbdKY/xQ1l0KERHDLRfVw9MlQNYPxmsf2EBKYdEzPfuA6YIOkCuKs
 kKR+l9uAcow2bOHY4D7WCTvZTZBul7v4EnFOxA5rXV1Fwi9ZyHJqJitTwfMDUcAWT0KWbPQb+Z7
 a5c4YPP3gH93g42t35Vd/kZfjKmsH2TZIX/XUR7B1ocas7I2Fwr1j3pc3L0Z1kw3aIoQi5uzapj
 Ybj+LYIJihMsPFN9XGx+x+QlALz4vM+5EyM8W7BXLjunLQxenGJ6IVOC9cSfJnRnF2NWzktFh8l
 H76bUBSxXqIdWiwhwifD+zaMMrQSM6avkl41mOXkF5EMvHeLeEqMp327vYb4hWhqYFa4fJq6ZK
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id
 af79cd13be357-94f11ff6c8emr222779185a.23.1797502070693; 
 Thu, 17 Dec 2026 02:07:50 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id
 af79cd13be357-94f11ff6c8emr222776285a.23.1797502070233; 
 Thu, 17 Dec 2026 02:07:50 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de996a48sm11786991fa.28.2026.12.17.02.07.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:07:47 -0800 (PST)
Date: Thu, 17 Dec 2026 12:07:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org
Subject: Re: [PATCH v2 1/8] backlight: qcom-wled: fix string detection
 brightness on WLED5
Message-ID: <ocojukxbpeykpe7smmk7z44aeftdry54h5b7mtwmmrfuj5iv24@ncxgwf4x7ckm>
References: <20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com>
 <20261019-sm8150-display-card-v2-1-86c05068efc5@oss.qualcomm.com>
 <sashiko-outbox-177041@kernel.org>
 <20261028145953.GD3605912@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261028145953.GD3605912@google.com>
X-Proofpoint-ORIG-GUID: maMjYvrj4O-0AdGvbm06ImmSh2n1UVUT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX9jk+OrHox11J
 CqhhKrhLKjQDU7hbYo2Sm0TqMan6tkdCRnIQD2riMr5q5uSNOa6VL/SYGyHKCRDPr/0Kml79C+q
 IAruHLon+r9ipA70iWvF+PQTAct+e6E=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b477 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=9kEsh1pE3Zk3MPBAzk0A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX5mb3jAMoHGV8
 sK3/FzhsNYDBLcmwzOogJB907/Fct7ihNJTCjd+oagdCtY+k9R89Mo9XQsj+/mnAZNplR/8HAm0
 ev5o9c86BTpeNydpfAc26wEhJKXgeHBFKoUCIRNr4ToDSqFgc8SOrY5ToVEPZlBDqWid00vAlz6
 F7yRWzEaSiA8Twp83XKTjcZCyP7MX0CTCLdJiLbRmRdtMAlMXtLiqnwnmKyZrpkO0QKEjLkZvKJ
 2nu0W6dCPh5VzvEtSR+MvfYPEbgjZRS3S887aJ8Pv4mQsxfuUxfMWpV+yMz8nwcCiyuIz6WBZix
 /BOoEM7S0Wt8Q2ghRfLz3Pltr5OxTvdZ4zsM0jo7t6oQANRRHJ7iuf8gfBAt2RR3D59SKv7lkGL
 iz/ZGvQDmuVr8Jm/P/5LjoD04FPowWwKd4UDYKOWmov2O2/9KLKIeWbQll2OyHAYMRcw43RojsV
 G4FWsmFley0QOLqzSDw==
X-Proofpoint-GUID: maMjYvrj4O-0AdGvbm06ImmSh2n1UVUT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040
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

On Wed, Oct 28, 2026 at 02:59:53PM +0000, Lee Jones wrote:
> On Mon, 19 Oct 2026, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> > - [Medium] backlight: qcom-wled: wled5_set_brightness() clamps 0 to low_limit on restore
> 
> This needs a response.
> 

Fixed in v3.

-- 
With best wishes
Dmitry
