Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68F5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXABxKeW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a3aw/U8m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01E9E10E19D;
	Tue,  8 Dec 2026 22:13:41 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C282410E19D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 22:13:29 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kk42W3769928
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 22:13:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=; b=IXABxKeWKj7xJPCr
 QA/anm1pV1d3mA0b4TVrGSq43z2faYrKHbcaTW4/u02dMrGhKtJjK01bDjvW5Ufj
 xYLhFMmZDPLEQO1cE2zNA8PTVrphiymFvPjOB1byQmt9NAAompPrTHFnBjCieo+T
 f0TB1Svf66MZ0I09+YGKewQxUcLY+/zKunr6eecZSmmJe5ByoCcxWNln1gJ/PvN3
 i2qKKf9a7BKdlPNWCcHMgpIbTDjLoi3s+e20Rshmwz7FzqqxfXJc6Tjm/yfxHQMY
 Wrv3c6kFx/Lx9oykbOg2yX/tdpgb3aRx/rtr20QUEzJFtIGnlOnm6YHj2V23NdWJ
 QcrzfA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres8ec8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 22:13:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3869accaac2so297717eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 14:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796768008; x=1797372808;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=;
 b=a3aw/U8mYIsUf2iIoMrfGO9PyxRUsYtra6rTnVuZwqpuPKSP+N43tZ/eOTl8HIz8Hf
 V4C0iK0/Pi4BXDPTs634e1ik0hFUqaBVeu+fln4ZHOsrwZLKmUCzxMjYf8u0edSYspxx
 leD6JRCuGjT2yhhc7kFchHH6tiY8fum9yWCGkODbqe+NgqRfdhWMDUsVuZqfAWrI1l9x
 3AQbs/+hrAukIarRpO586zRubziyKpd68VbqrnP5ceTHwsuL/irlqohWc2ZhZrOoiEzn
 9DgfZ+JF3EmqERAnTk1lzpR/wXiiyKxG8Ec8pM4cORzs0E5dvbo2uqwRVuMxgxlwJIeU
 FPdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768008; x=1797372808;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=;
 b=eEsXAMppmNm0+svnwLM/6UYh86/8hgNuoyvqwMGos6Ntd1SZHwcGvo0fdc0NkJQBME
 QmcMK66Krq4fuLcK/9+hfSgqWOXuBXvJuWgBIoKuMgpVkWYkgqWuXef1Bfud3DL/tb5J
 c/Io7Ybq4uD+pgQwrpv8QvAjDcIb8NT6B2gykbrFvjz2QJVI147Z1xaqRq1eGiME2ANA
 SVvFxbfFfUqri8QG5WyLcPxHKL5Nh6nyeVnLUflg4n60hKtws+CLc45Jw4hRlfUrfIHx
 9niuizaDXoxvB30PLZlAKMNAFp/QjhK+wzTkPNghCxOao20qNkAYEKQuhW/H9ki84WOQ
 AUyw==
X-Forwarded-Encrypted: i=1;
 AL+hErFpkD1cUqG9jWDqR4qyDC5cgO7H3ovvQWLTE1fnNPXrUWzglNMTzW0viB+eg2D2+i7b5rdOtVvM3Hk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9IuKwysmN17SgX+dW2pN6BKFvS8dSyTS1qHUuglxPVRUN3zLuS
 70EqXuaGl4OXhlz0pJJMY9Hq2K1zw//heJL9B2KwNNxA9kWdtORmrn7CpVKBJUUby2pTSKz8MHK
 1/xw2CdyK45MYZihK1Pakx5/Ryb5ZtwNqsuy61/ArxpE0P58m4q8xrmic11rCCJ9u5lgMWYc=
X-Gm-Gg: AZFdTZfTJHb62jVhwWfxHWwXrJK4hO+3twCBRFhhos1MkFRdbcNwLcmaB9cKiiLM2iL
 fdTRrrV5qz2eKjRtAm1rOrn4TbkXi+ozwDdGOOqSDYKrp/FLmoY+AikYRiEU9k8Qyd/4GPcNe9L
 NL96sJE+bNz3B0JhQczjIQgfizH2jtxyA3XMQ+B8Ujizfl5hqQQUbOI1nsQUg79hGSRqYiqcXCF
 KltPxamYxUaVI2aR6NBFX+nHfdKSHToz4s+PErEgz3AUx8FvSpG59m4KAzxL6JmuF8TvO8e1jtt
 U5RqK19LBF925M/FzroCBay9OTqQ2Qi8x58DDMbyyhr0/5YaiVUzbrTEaL/7GpvO3bgNTzLWEZu
 VPjNHie5hU/AKf2WjILPOMrk3tKungG7mEl5BTUM3+Xuh880NFQtopn6L1SCDo66e557wM++MG7
 kW9Dg973wIaWniwtpqie0npQ==
X-Received: by 2002:a05:701b:4246:10b0:1b5:ea0c:15eb with SMTP id
 a92af1059eb24-1b5fe83c736mr434128c88.7.1796768008325; 
 Tue, 08 Dec 2026 14:13:28 -0800 (PST)
X-Received: by 2002:a05:701b:4246:10b0:1b5:ea0c:15eb with SMTP id
 a92af1059eb24-1b5fe83c736mr434100c88.7.1796768007687; 
 Tue, 08 Dec 2026 14:13:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe5a16ccsm1654376c88.2.2026.12.08.14.13.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 14:13:27 -0800 (PST)
Message-ID: <6965fe1c-1d50-45e2-9022-8c71cef53a25@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:13:26 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/qaic: Free the DBC buffer on management transfer
 errors
To: Haoxiang Li <haoxiang_li2024@163.com>, carl.vanderlip@oss.qualcomm.com,
 ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
 quic_pkanojiy@quicinc.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX+PO0+F+NtvcO
 tkrblTU6zFmHaS2/oq2qLrRr2oduhGVjwFa7isT7C3tGmZZo+5YvLBznpqwYGrm4ZgIArP8cHif
 AkfDpza5ls6ULIfU8RGZ/dlAIB9C84Q=
X-Proofpoint-ORIG-GUID: oBu8Z7Wfo1K2OkYceQLZoJrMMWHV-Csi
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b188109 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=xihAb1blScg7nVjYJ3oA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX6sXPyS834s1s
 KPPlhVdb8AB6orr8udvXboBxnp3W3zuyOKs2LSFvltB0TCuTq0GvGRtml4soZBxk8qUZ4Ab0FiA
 V8AUA8ktQWvWprG6SysD5Ro+ooUQ6IxV/ZfodCsus0/mJuy8xuYtRKAYfonaXBcJPDjVAd6c6SL
 nDSpSaaZ6Hd6jvzzLjy7qjACTUoeHON9Y3AOZOhWjsFBto6JrT6opz2u7UMFABqw4AH4b8joSMN
 VhX6LvPj3pWtSswgPSoyqqaouVYNx9EIjUVyReAxvIOlXpARevfKxp33QDCBN7zDc6j3+oaELxv
 BEqxLYS3ETctWiTJPDYc6IPiBy1WKzCBChb2uVi6oyGfXmn+Z+NIAlH6PnacLBI809hHFQ+KFZZ
 WuFcYPvHa7v9hMDbHnrYkyF6cSG7QgnEOIXXIzvPRqIjMA6Qd26niUglRpZjJ8RNHoCftTbb52M
 Tg44KmIl76omv3sqcug==
X-Proofpoint-GUID: oBu8Z7Wfo1K2OkYceQLZoJrMMWHV-Csi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080081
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

On 11/28/2026 2:33 AM, Haoxiang Li wrote:
> encode_message() may allocate a buffer in encode_activate(). The
> buffer should be freed if something fails later in qaic_manage_msg_xfer().
> Add free_dbc_buf() under label lock_failed to do so and retain it
> on success for here because the buffer should not be freed if no
> failure.
> 
> Fixes: 129776ac2e38 ("accel/qaic: Add control path")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
