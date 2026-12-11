Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFC9606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOloYjC6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A049A10E982;
	Fri, 11 Dec 2026 14:06:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5829610E982
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p44S1473630
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=; b=BiPNpW1y89dMGND1
 gU8v/aPDAh4r8ae5zWoB0+8Dc/bvC+nEld1x+I2/cleVv7ksNm5KpZeQ2bdxjE2Z
 l25RgVJ25ZIjvv5qXMO2oTttJ3IQF1S1vj9CT0qADTlSnLEO2q/kEc/c8LCc3198
 P+dbqYmMHvcWDR6pbTOOkxLLgl7ceQBtRkecMcHqCbefyiYa3CdnrV58C0d7hNjh
 boiUXiF5AmKKiSIo2pPG1zVycpMB6EpqYtQRLnN3ybscQCvG1rGTxHUe6y5WZ4zw
 wf48apiN2x6VVtuFh6CpL2O9OIxPyQmLrlAzEQBuCZmoIY+dqHHEU2eLqwP0MzZd
 l+MZnA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1hj6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:05:58 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f0282786c5so59369e0c.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796997958; x=1797602758;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
 b=HOloYjC6W845t7FDJtHXIN13690jbmHUFOP78DlPbmVysnnrfXJFyfrvWZJSUmQxtu
 lkGTFqaqr+ie12Ug1mr2YxCkOy4jGEo7qAVYD/IV1HMBMLgTEZZ/uEfc2Gc0fvULL1vR
 1Wy61lnwctO1km+HPkpiOohynvQGfTpTDkqLa5avF3rlxdv3tDfpQxZukUHjv8nekdsJ
 5lGF3wvN7jB1Yml3X9qmys2PRjZPIvuRvcFssmW7xCy2Wj5fr28Acvjf6ayt9/lddlju
 pNLE569qE1SGnir1rdcEnOw7+Y+YuFZ+y8SzOAxNwCB5nnMV60Spzo85vjEHO0n1Ktbm
 2reg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997958; x=1797602758;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
 b=iwQNTiD74m0w27ikF6sLIgmU7RvF77paTDOoTPPzchy8VoMQXv9YMQHe91mQdyVpD/
 0QT2X4di3IWVJmwWU9ceeOa/QW1UD0r2+hMqQtN0vQwG/sWtA/w9VfwNVLePqtqVc6eY
 Q5NBLOZiTKT7PQdWvWaamqG5bsZRew5u/lyiLv1xDzF8yQVFv/zDpKIGsQwYxjhvlEEW
 ovzY/OX3PuKJSmuSPgzRCdMG0ICayqB5XpBua0ofOLmgPKvrD4SVQ/BywnLJlGvityKQ
 vqpEnLEZHwM2Woyjs1o+ikHDlkdUC/IYgogYWhd1E/49L6EzR76QBx5oECkB4652qL31
 0Ceg==
X-Forwarded-Encrypted: i=1;
 AL+hErFoccO+kSHCwg58RtZSMXIoMOAhh0e6EDQ39bpQ2x1rFg6fJznA8+qKcS4f7K67+kRCADUlNt+qTpg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFxxbijuGQVNtBpg7R3kOM0idDkKiGv51JQpbZoyPy8kWjy+C7t
 W439phtEQpLL5sp3DKnlU0Y4MBtrm50WGitWvVjFoFhF2JIjNrla1dTGuhVeORryNLHB7GKHgyf
 dZrCJ3YLufPuCiQ4OSDNlJ7Wy1I23jb9iNcH6Cva5eyf3E6qZJR5xPwRZ7yVui6w/p7er0lo=
X-Gm-Gg: AZFdTZeS7Xw2ahjvuw3XBgf8IANDYGezYyqC7pqeityIEM3z1CwDKWB1qgo6o5AO4jl
 p5uqbWQIT25i80FbXDVry7MQwYzinKlyccyCxrbgRWwno/O9D+OyVAidqhnGDsMKk3kBb38ul2Z
 RGUt3xPkPInA1SUfD/HGp71GLnMGBV8Z3AECH0YQk/V4P+5/zlWKvOOCpYqZ3iFHKzqlmpOYmRy
 CqRvD5w1RqYh1jJVEClgqxxfcoRwnDxPY/DHWgO86aWbYD+h1COR7jpEM+Tbo0v1hjHohXO6wxI
 blU/7SKAbGRQacuZIZ9Z+Ts+kgfLlSbwuvUL6/cdb1NiQ2Dsyr/7ndDrahCD+zzAxkYmBDit3iz
 ZMd7eyeFx/4/lO5CvyPjlBMtrrRfJWKEL2pvRObYit06ofS7rWHqbyPhNsihQUEJaQMDrTrY=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id
 71dfb90a1353d-5f06c0c949cmr760287e0c.5.1796997957662; 
 Fri, 11 Dec 2026 06:05:57 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id
 71dfb90a1353d-5f06c0c949cmr760231e0c.5.1796997957167; 
 Fri, 11 Dec 2026 06:05:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d09509d0sm83371066b.22.2026.12.11.06.05.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:05:56 -0800 (PST)
Message-ID: <e0c66fee-addb-417a-a2fc-7246d161ea26@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:05:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/10] arm64: dts: qcom: sm8250-lg-timelm: enable
 SW43103 panel
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX13N8X0M88ALW
 dSx8WE0m64HrcPZGQA0zf4Ib/XqIg+MXE7y2zg1nON1vLX5pFLUTk32vBHLdo5zP57JysH561F8
 bBMqFYfJBXqlf9RykrmX/b/3hBnAFsw=
X-Proofpoint-ORIG-GUID: M371d0yPN3x2bmLTx2yQDMuV54AxJdzp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXyVfv8txQNQrA
 XusApo5AfFSglf3ouwlvB6dcfJnv+pMp6VhhznszgiNTND9vepAIembLhk8x4nY9NnxI0M60V7k
 XunQEUdnVELH4fpc3sTcjGCM+SWIPW0bDfOTjb69yVHDgLgXxWGyo9815aWBzzl0RDBQDr4LPdn
 3hOSLr1NuXxPfPMLXS8LSStUMwJJhlol0pLXtIfw9Qo1fS1JB7r9PvclUKR73DE9ytVja7jvGIp
 B7SYYVurNKMlxz6fyGsjmnGgnixsre6uBs4NpBz1hMxP7pEN0AYH0VBdLl2XTg9bAmqLDbMl+6C
 plq10Lr448ulGJgN3muxt4RtJAhjraCmv+ACMtFznZAACHIefjrjgRBCIAlcDjOQ2bPYDe6Ec2h
 myGx6xfwqypAIX1LB+e25VOPekjm346MGxuecwGSJ1VYgqVR5DESp8bfaHckATBAlaaQzWW7kA4
 JFW/R0vH8K75iNtYcDA==
X-Proofpoint-GUID: M371d0yPN3x2bmLTx2yQDMuV54AxJdzp
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0346 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WFEntY7N4bXrkElhsh4A:9 a=QEXdDO2ut3YA:10
 a=3e4dQu4VzkYA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable MDSS, DSI0, and its PHY. Attach the SW43103 panel with its power
> rails, enable and reset GPIOs, and four-lane DSI link.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
