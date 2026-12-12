Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07917606A33A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M68Tu8aD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ByYJVkxM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65F0410F146;
	Sat, 12 Dec 2026 23:18:29 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 511AC10F135
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:16 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCKVwAH734213
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=; b=M68Tu8aDTZuFrOXj
 ffE6t6ushEJjhm+S9rJePe2xdkDovOqW2GGZWBjWjApc4mZDU7TbYb25LFmmdGk8
 Gpd+4nEi1wMEPR6HzuGtidkIgEeh//BlmLvNaaZfsTiGJRx8gRvgXLVuhbKsvbHw
 WCjYvCdb3ppPnG63qTTGdnSiRSDCl1mW6NqGkrJiPtutejZE3e7CIpRp+LULn7SX
 TdG+IgKRCSxTApZJhQdsOrn8+DvrDp9xUBZc1LpsvZR6cy4X+jf3GrdYipMpQjBb
 JEPHrq4PqHsZIb7hEmr9/NpszkWoHEyeRyH2plUGBsru5lGrDWkFgc2zoZRQrT+8
 kKYGYA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1mam-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d3e7ba879so39750961cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117495; x=1797722295;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
 b=ByYJVkxM8qCDABc6v1j48Y5D/bfZ/yTV40dZwUsg+qrs+yvpsq3j7GjqOyaIAuq97m
 BHcVQV6IrUMlpD0cFzaSsHgIOIA5fq2RNIdYgkVWFCPe7nybSPsVkBpfzYf1LYJDpVKv
 OgO+9WRA3QWGZW2Q7nsjXMU2nq74D0tndsBRRzpoVQOY97IeU48OZuR7D3WCEfH60B1U
 Ll6BZgUe7TTtGNN6dUcyvONFUstVorP9t7rsxYJBPT3beftQlj2XUOE+rG8WFXYkquPa
 Ti0g1dMET2uiQWV7iB0zSCF8O5vY/lvsqAE3bpsfNjeW5bT4//dc5RNFTQelM59vRz94
 Td5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117495; x=1797722295;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=snc5f/B2kRRsg6ejHCHkW5eEyaIqfmkYC7VioFoIdQI=;
 b=XIEeYcCvHn8JKtKkXbfNYJYQupakS0MZOyhwEVjqRq62XBVuUHKjR8cv6lIE45BHy7
 05P0cqILnA3gHVJIEHFF3Ozy9vHXKD8iViSTM8XIwT7I3rc7Upg0z1f7I70+4FrIYU+G
 1lR56Ifz0qC05gdewC2Zo6V9LgKAwlNBzABFENsZUj/i2UtpbNeYi5hVSuvqVKRVzZNl
 O7NZI/SReVYo6cy70d1hgBv3NGvC+LdttJjac84eA8FDwToa19hm/cTza62GqXzdogit
 EjJ10UHHzTHqGE87iSFlpV8ch7pnwFQlRpqzV2uuIaooIOSmfeKk9BYwcfJNLc89Uaz1
 MGfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFZplbbPgnmnnVpXgcnWZQ2LZKDzxV1H2poA77gyvLGLyLmnJ5HyNyCGbJWo5Y66csJV+UYVO+VOjY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8UM1gDYf290n5tEm1MFPHRweHE77qA/nrd4XYKAuvGmGrR0ygN
 8a846uXMBpk2YvDa6St9BwhEGjQ+aihRRMy6l/Tw0HAPntloY07S/cq+UQYV+oVsbMSxr0XWFx4
 lG64Q+fbtf6m8QcXcf9YwnXpdodNaOp4GdqtWfwqcO3C8LJoMHE6owr2nS7L3JGqS4eu1Lhg=
X-Gm-Gg: AZFdTZcVgCZTV5MO/2g/vGhqEplWU8XJ3xGEwi2wwu5eu0zruwK4F/D3zmMJu3jzAXU
 D7apaXMNfLgdjZvhORMhyQ0JfX2y1PsttH7djtojmdZpVTqUewaDX69XiaF2CwF7DE5zNm9kU4K
 7RxdwEz9YcAmZ+HI+iQsgOYIiLnecxKkONnO0ltptZhv9ehOW0BpATqdb9+F6HHYpqCqezMX48b
 fHC3oam6y+VnOSj8n2VIeNIA4y9tRKFddWTdHJwcoB9WAZvDCdY6HZTcnzFknbmAu21CJ7FIQFB
 kbg3mI7tLySJJXbe3pffzettT9fwAEFexyE3xvNxgb0BqmODqu/XcSUqpLg9Q5ipdPBALSFn7RY
 hAK10p5grkRBPPF9b8XrA1IHV2ke60nCn0murSnmGk7InV38Jbj2vPxYl68GyjMH3/JU1T7A3gY
 Ot5MRSwuSU24hkm9UaLELR2osEfcfiAvKqWOuejqjtYhRGCHR87Ylli97Zh4kEaA==
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id
 d75a77b69052e-55eaf3b0393mr37183631cf.48.1797117494918; 
 Sat, 12 Dec 2026 15:18:14 -0800 (PST)
X-Received: by 2002:a05:622a:1654:b0:55e:af3a:ff55 with SMTP id
 d75a77b69052e-55eaf3b0393mr37183061cf.48.1797117494373; 
 Sat, 12 Dec 2026 15:18:14 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Michael McAllister <me@michaelmcallister.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Adam Skladowski <a39.skl@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Fix SM6115 MDSS register access during runtime
 resume
Date: Sun, 13 Dec 2026 01:17:39 +0200
Message-ID: <179711279330.3092400.11797639017104903812.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
References: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd637 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=JL3phV6UH6-srSLrAPYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4KWjw0o9NCWQ
 WygVWhBEM7+Eodvu0FklDTkDjPC7QGuXtB/1TN8QEpibfb1y1FcoO+ioU+uEwJsmL5eGckXlFFg
 Sqs4XPVoGRvd27zOtEm1TW66tMujNn5ySMk3KZXZ0d1brm2U6eBVTX6KlSX9n5XHJyu8XBkV8yG
 Ch6ivdwfF8rCfWNgOGcU1YihObT5D0sQML+XF89sVrdwdmtTWBMdhsHu0utieknlMGFioCNEdkJ
 oOsUTO7Yg29+al8Y/7XD4xOryAw2kTtUFMfBFNdy04LpSE+zfOCZF1+wTIvk4CaacAz1NFxtvUo
 7fO8V7j+EDRkV1uIhDqvsibF5jb/RmHl+rnu06CpJ+jxhXao940q51SLBB95dqDn9wGjAI8XugO
 meD7DCJI5dxC08cs1MjRhgYtqMMYQOYmZ57fV0ebSZp++iAO0SZRiEgZxt258/6Htl4lXuygPSi
 HrlYlRm20SYYzOaJJbA==
X-Proofpoint-GUID: bRxpby0kBdEBIUmqCBpmwdI1JJ_SPtnW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8kHpSCACMDoS
 WlRhMX0oMjocUY4GblWX9oa1dpdyAb+Ec03BFX+V7loBOc/Lc3C3lPv0YF96VQszyBhXfEhiRJ7
 tctGJ7YFrOkwmvf5W97w/sJ/twtWXus=
X-Proofpoint-ORIG-GUID: bRxpby0kBdEBIUmqCBpmwdI1JJ_SPtnW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 26 Oct 2026 21:46:23 +0000, Michael McAllister wrote:
> This fixes garbled compressed scanout on my device (Moto G10, SM4250)
> after display power cycling. MDSS needs the DISPCC AHB clock before the
> DPU child resumes, so this adds it to the binding and shared SM6115 clock
> list. I tested this on 7.2.9 and power-cycled the display 20 times.
> 
> Changes in v2:
> - Remove blank lines between commit trailers.
> - Add the received review tags.
> 
> [...]

Applied to msm-next, thanks!

[1/2] dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      https://gitlab.freedesktop.org/lumag/msm/-/commit/10b1f0f5d121

Best regards,
-- 
With best wishes
Dmitry


