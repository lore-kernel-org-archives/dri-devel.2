Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88966606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzaFhiEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bn8r66/p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E75CE10E90B;
	Tue, 15 Dec 2026 17:12:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FB6110ED5F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:11:53 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwRZM889853
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:11:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=; b=KzaFhiEa2fEnK+Lv
 YbEkZPK3rB2Nl3l9DgwzEZ7SUErCnwOc+YwkkQ99jeGFAaNAc5fK4d57/PQHh+w9
 AkPP2VnEiB/QBQmamAxERsy2q0qGBBm9gsvSkw1PoPn+gnKcINscaCFtdt6ryEFd
 LL3by3jpwjz+kvhdE3IsKQgHUUMrTJQCqtxxho3AuSActkyRDg9KLWe6g+oAIUdo
 bWky14eVlUTtN/oqwYHP2y3C4UWfuzRiOd1gJOOokiTKhPOruqmzYRVRYSlpCOS7
 tCJgfQIxq8nvE04s9ia1tRUHAUa22JnNrpqBgHjZa7L0U3pxXBUydQvlvSmc8viz
 nBYP2Q==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48ak4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:11:53 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-6803d3bdd31so2060148d50.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797354712; x=1797959512;
 darn=lists.freedesktop.org; 
 h=mime-version:content-transfer-encoding:content-type:date:message-id
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=;
 b=Bn8r66/p/1LHXV6s2zv9GQUj2QAZsKmotiOj4hxaYg7GHhcX35WLVJjf79D2xjHQpY
 NnZj7n2Ftb6OFP2PsfRG2nU3f2HHcBCdfkfumlKFTtIWd727PzL4NQDwWvzKt33b+x7y
 ckR71JCwx8V24mfjPHm2tcp4kCypoM5/1yHlbP8auFr7VohM4Ll//N+xIYXx/nmhlXIX
 EAIDlxCy41EVeOba93yFi6f1dxQIdQk6I9O4YQvyQFgb5GVjbz7ZzgtuzSDpSzHmosJh
 Q513x7CZQGlxf52MXVhbRGYC32tNmFhAElDBCJJM2MRJE/O4OJeJrluS4AP9F59uNBvL
 Fvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797354712; x=1797959512;
 h=mime-version:content-transfer-encoding:content-type:date:message-id
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=;
 b=WZIx8du2xUor+dsUBdHRo7CanXSiLryk/al3wsPuALYSpSHAf1j9tAvFfumknAwUu/
 CgQS4SWXCTGeWOghqf8Mi/6fSFhgqQCC0TVW3pT30plo88xGG0Y27Hs7+7ZtFXrkezWx
 jltH7roZS9R2VJTLjOByiYh1Ho4K5mtRVD46dnB3mlV+r6bi3QStI9uYd+u3StMjRVf5
 wzI0nluyh8MZ60XWPb74vE2RG5Es0jXbB5PwJsEWuR/JvvBBWfngnhYYZMQLIg2R+BRb
 bwBYmhY0HGtIn37KKjN58KjN6Sg5ka6zRaW4hJf2OZ7Uo+a3dJjntW9BeG+FhYkf5NG8
 8Tyw==
X-Forwarded-Encrypted: i=1;
 AL+hErFIXXCUvl+uEWbJJOB5L4ZRlJeQ4KeZGK1CZdqXnrZuKhXBrH6YWrsbDVP1nUTNYAalTDwE6Q4oFF0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8AgpDvTNWyZv8zLbPfGdNzffuBlvgkqkbjN/5sXh2F6p0pSS0
 P4yUEVZvJQHwwCjVLbFhczj2Amw/+hOI8dvu8yhzW+4Y0Aeq9e2Wl736Jm5C2DawzuiK+rqHB/X
 NiXfzc4sP42s/D0WkEtwBh6jkEn37VAYe2bt+KNZmz2Qoy/o4+DMTial86Z0ney6w2NuZ9R0=
X-Gm-Gg: AZFdTZdkWFBy1zt7lAGCxUdxTaH351nZuRpMooFCx6ATedPCxs0Oh0XvJ0z0hfDB1u0
 xvgJUT8pFthkTCaZuFdhvVEEnyN5COdpda4N/I+RbyirChBG0kqetn/jpY6iBjM6mjIaObJI81V
 EbwjH3y3g5SRC8YNyyt9OlQaoClSwyAG5G+IIuZdgGHILoxvRXOSx1hZ+S65CgTFRrtFFSXOuSi
 34Lt+b6f0cXCkAYZyGj5dEEixrKTDnDQDlBbhSqIj9cx904wUrzhWe7svKIZW7wR/jvIHWW0Sx0
 W8e/fvu1LxSKPaM9SVC4xhD4ZkFRs7sWv5C1Z8dywDV1V1dqbkRGU3gZV7iSTKMc+8Id44tGIz4
 79YD6ATEekEbDWVjRrXXNaI1Uhz9Z1P2tANxYp5yx9H74T1Ox/yEvUZNyRZs5Um70o7UjkHbwx7
 0Jtx/ehLnL/Xs+FPI9zbO5VtWAFpnE3oWHYNyf9W28uK7T0VShLv/H5vg=
X-Received: by 2002:a05:690e:bc2:b0:67d:affd:e015 with SMTP id
 956f58d0204a3-68067dc850emr5408062d50.37.1797354711840; 
 Tue, 15 Dec 2026 09:11:51 -0800 (PST)
X-Received: by 2002:a05:690e:bc2:b0:67d:affd:e015 with SMTP id
 956f58d0204a3-68067dc850emr5408048d50.37.1797354711204; 
 Tue, 15 Dec 2026 09:11:51 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680953a8d7esm932825d50.14.2026.12.15.09.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:11:50 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/a8xx: drop the Hawi GMU CX regs that abort on read
In-Reply-To: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
References: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
Message-ID: <179735470951.142004.8312984000540847114@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:11:49 -0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8Qk/QdZ0NCDA
 KsaMxaNhb0xx9GkYVKcmaa5L9KdSfOL9ZvYsrZtP9lk2T0n6J/xBKK3p3PwB+8qJ0hMctVhlapo
 0on1nsKEAZSAvCFBd45yJOw+6KlO1aA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0nM1JlPIdP+d
 QYfnfghIwptMIIeSgHOCdnsPG7YfmdWXyrDfoGB4CjjuzyoCOXq1Clds1RLxdV3vPkgAyv0t9wu
 Wh/gxcN8RZyYliuiaUVA3PynQCz+eZttsInspSaL8qRUrOt7PaXtO43QmUDd/kmdV/3NbGm24a7
 d2Dwopqq7VCJGv4U86RkX7yGHtiErS3+PBD++ZmL0QoMdoYyGeg/TMqHnF4YA5vQt95jBn9mwd0
 dV33sMPFlcWLkzv8rQ+JhoHnVyTwM2itH7HrePBEQTzN+GlNX2uAsp/Jl6j+1N+VJlOjbfUVPGr
 +2uvSjwMelTi+Z7FZL9/hZt/fsDpVmdtaAXFjS5MlUCnu1JB9id3u6XlPpJio1b/DB869bNlrK/
 9oRGUOyGH1zUG1EYdYJJcQpR/ukSGUDAvyEfx8+HqRCYgZVHJNPzInD224C+8tdrdWqQMNjL2NH
 DvvE9aIKS+3T3fsPuvw==
X-Proofpoint-ORIG-GUID: Ut__yirXmEpE4u-mH0YfOKlREaEwTGed
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2174d9 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7LLPHdsl4_J_I7TWPeMA:9 a=QEXdDO2ut3YA:10
 a=QYH75iMubAgA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-GUID: Ut__yirXmEpE4u-mH0YfOKlREaEwTGed
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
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

Please drop this one; Akhil's "drm/msm/a8xx: Fix crash with devcoredump
on Hawi" in his Hawi/Maili GPU v2 does the same and also updates the
pairs count. Sorry for the noise.

Link: https://lore.kernel.org/all/20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qua=
lcomm.com/
