Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F437606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLpTMYKD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpTZ84Vn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 950C910FDB1;
	Tue, 15 Dec 2026 11:14:55 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B2F510FDB1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:14:44 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFA4LLp1465274
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=; b=DLpTMYKD2gBxK/OT
 5ewLA+82joY4qpi46bQgg52Mekt9hvbTJa10tvbGmWQhh1UXH6J+F+nQaf85rM4e
 3c/3MJ6Np+j8+SW8KfGL2XgPkPm/m9wjJhXfgmaxcob/8fGJy+8WH1oPHFVgdc8o
 ZnZBICt/LfxIzrv4J3Gw+6QE/lmrehe3LTam+iOjOI+Np/IaX5/se+rWHOxCBOId
 bxQbXPDqX0H2s/3mX1xJcPWQAw7bmilGZmLTgnqZEAZ7F192twwsEPLl04Ds8t6T
 Q/McWeI3OYLsB9p+Vu2oeJMlzplCiFXXVVNiFmrRT14it65tG2UjQk1yEh099YKJ
 Uh0+9Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41jqx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:14:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-550b1b21674so865711cf.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797333283; x=1797938083;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=;
 b=EpTZ84Vne8N3qalKCfXrAxM4N1ZdMPwGTRpaH4bcUTrHwpcXvyHX2ibZATjAInUDU3
 7IFzbI8oIM1HiYmnlBMuXMPKF0QDCPEBXHHz/e5EtSFjulCpx3A9TzaaMUTuQ/HgGTPV
 Q0mKAcY9FXsUzSLk5n4ObgEAWFaCDgfC7lBUbn5V686KniM5y6qxGxpEMys81g1SqwdS
 FH///iZYHkPxCm+M5JCZDDEZykPmdRmxlrAgMGdNsoxPma4ULoAcallZWUPRjByu2xsm
 l3+r5M+tLZI2r5oeQeyFhqA0w1rG7BcRspxuhuKUgKdZ2rwL/EhRaO06wzdiGjOTLcCi
 ehFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333283; x=1797938083;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EiwvNepsLZTNSqqZhDG734Y7fwO5+njnwvUs77QRYZs=;
 b=dE8gu4R51MwvMzSLO8cYcMRyK6JOYyxMAFMSrXjvoJG/Kz9rsiwbWnpW0jBJJr778z
 Y/ZwsCla+DJKyvD2uUidfpFWZS2Di1lwvOkH+jqWkWAs8af5TZkgVJ6VO9lYzRU5IuZN
 JpoVf+YcKs/+Etgg55Z/4yeRo3dPvFeczw4Q+YusYVE5qGFUp4vbiQG9n1PRNv2elUcZ
 c9B7kg6mFiTztn4pyk9aq6yGBn/eplMmWII+wZreg7k3fjfhNL2RW57RWCb0E4MLPSUH
 uwI8YomGDkzGiAgqADyQft3Xto2pLROuNm1Mp0wTjP9Rz9qZHQRsVT0yG8rIPdaVMB1a
 qvRA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0+pfpsZTEc4ZNOQrMEvQ8Qi6l/LJ4UyujVTk/tGi3ltTansUA1UNypL0pwkvHtbgnO3IdFQD7huM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEBWSDE+6Tpb3pMwuOq7IVhMabroBHNnVqLXHmrWnTH5trbdUQl
 rkj5EBsdowpk9Bg8BmPMryW+sUeEZ9+2oPV6Aro2eFIYHq5DNjn+M+tyLS/M5lvfVOUCrrcVBoN
 D11p3F8x064n+xESOPts/5Cx64+TGwqueSFL/PTcRBovaazvx7uHRdk0/wQ5QqSTzdJnS+nM=
X-Gm-Gg: AZFdTZfAMZYcSUZTe40qRj/k0kuLwO8X4USYsTiTlLu804EVp9XDrOUQRi8UCVYATgK
 q7khGQlXZl9znC787uhQrZzbAH9dzri1ra5eQggXWBnyPAxaN/Bv/ir7SiEVn5j23uBh31KNQ2h
 CYhvvk3yWVxMKP+lZ/HSoaL3rjwLUZZ4Oy/iwgDeRzHL78Jhmbuh7ZgExUWP81Pk89ySqiiluzH
 XBOdXcD5iAUcGhOgxd0dm58Doht5zrQtF8PcswOxlKyYjsIpjSOIyJHyiP6IVXZcowjGr5RJNYO
 4Qw8dxhnl6lEzvnluf18ZlPVcYnweQKSRbjltPHCi05oq4b7igf7Yv9WlfEuLKIikA8MT8VzjS3
 WcDW4/UkbSJXjWIfIx67+1ydBJs/K+7CZHK3rhRnqczTD8Uc3XzvYeLz3M8TzThtNTNpMHq4=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id
 d75a77b69052e-560301ff45bmr32120981cf.4.1797333282775; 
 Tue, 15 Dec 2026 03:14:42 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id
 d75a77b69052e-560301ff45bmr32120401cf.4.1797333282099; 
 Tue, 15 Dec 2026 03:14:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578931b5sm45722766b.58.2026.12.15.03.14.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:14:41 -0800 (PST)
Message-ID: <dac3908b-18b3-45c5-9736-de9092f9f308@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:14:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] misc: fastrpc: expose unsigned PD node for
 compute-capable ADSP
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
 quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
 <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b212124 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Rq7bUKYEei89WYC7L_QA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Aue5Ii0tNxS14tvwn5MbRHGL7yKoGxn3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX/UdxlZenI7jR
 QQqS86kD2fBB7PggTLuekPNm0P0YYyP9lsJUXbnG3m6WBDaS/yELyU8QdwXtgev9U36t13nMU3a
 oqtXYGOrRz5fcJolNd345rhXsn7ba9arxzEkLV0Xzv7rxetLnunNlIThRUeqI2b4ySwvM20Nq9i
 cWmIqUPlcKFQXPLbhPD87Vzj3y4Iw1LPPwp8NndEIbNrRk3CNbiH3VrflubY/wPid7Nnt9qXBhQ
 ZOWq8cX0tAF47Fa1iIJgJDSTRIlXSW9Q5uNiviuO8JHo6EUu1tj8/osDYFVVPz+DGnl66pjDcql
 Rldj2cyTfGPKMcFmK1Wjk30G3GLfgWmudLd9qaQ8YH1R9yhK2huTVeu1WhEc3UrGZa4UYXefVos
 RZYGvUtJLaefsZToyaVdeh2FYgtZecey5Ne8sNlstGzFTYHsKx6XYYuL7Ux3ueMPnrgf9fhzSc6
 fuNheJP2UZjiP69zJNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX3L9pQtPKEyYs
 4QhF1jR+5R2C3Xj42zLhsjJo6p8aA/BmVvCj30nH92kLMKF4yJVEeTVkoypVi5AinfK7xkn1SQn
 jfL3dzGvXoKazupmG1f75qRPqYUm0Ng=
X-Proofpoint-GUID: Aue5Ii0tNxS14tvwn5MbRHGL7yKoGxn3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 6:25 AM, Anandu Krishnan E wrote:
> ADSP running a compute-capable firmware image needs an additional
> unsigned PD device node, same as CDSP/GDSP, instead of only the
> signed node it gets today. The probe-time capability query now
> caches the DSP's attributes before device nodes are registered, so
> fastrpc_register_devices() can check DSP_IMAGE_CONFIG_ATTR_IDX and
> fall through to the CDSP/GDSP unsigned+signed registration path when
> the queried ADSP reports FASTRPC_DSP_COMPUTE_LITE.
> 
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
> ---
>  drivers/misc/fastrpc.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 2c662d463..db4da8d95 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -90,6 +90,14 @@
>  #define FASTRPC_MAX_DSP_ATTRIBUTES (256)
>  #define FASTRPC_MAX_DSP_ATTRIBUTES_LEN (sizeof(u32) * FASTRPC_MAX_DSP_ATTRIBUTES)
>  
> +/* remote_dsp_attributes[] index reporting the DSP's image configuration */
> +#define DSP_IMAGE_CONFIG_ATTR_IDX (14)

Since you added cap discovery, can we perhaps add all of them, and
expose them via say debugfs in a separate commit?

Konrad
