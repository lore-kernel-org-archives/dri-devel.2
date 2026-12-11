Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0602C606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TypAzSz5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C637113411;
	Fri, 11 Dec 2026 14:07:36 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C73D6113402
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:25 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p5Nh1473675
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=; b=dn5wora16WVj82JR
 +Rsi1qOos0c/2ZkULCo436uRfhS+wFohQs8zVO50X7d0FRKCB7q5mH30zlHzBHpH
 IHWh3kZbVzlnarc2CfCIUUZLlcUJH0W44fLgpqYx/dgWni6Qi64cKD4tom45TWav
 2Qj6ERFdHeC2/AmSmesNnWb4zuC9ClEW1S+nr+lQfyFtitxTRLy7aliR3VVf93zH
 4PZCqNDwTnqaFuOqZ0dMX0z+nM2wG07q8n3TzLHpyxULWwIUH9jBWKf8FqsWesvw
 GpadnuLI2z9GpueMM50ExhQNTovIgeCSLk5aFepCutILJuj7ALhh9qg2Z6iVTMdE
 1mR/RQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1hr3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:25 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5f01662579cso57800e0c.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796998044; x=1797602844;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
 b=TypAzSz5VzV9y/0jA1Q3G2qh5Cv2jcAWubt0gorZzsf0qEb3V5G5YaMJNDtTUGoVCu
 le4w3I0HzMDLiYNpEKBKcaCXqNbyZ4x17OOQWCBTSQt9cU1ZcLMH3GFVfanM6oJavupp
 TAGloWeNZ6Sfz9dvK8TZjTVJot83g/MAN8hkbdvrzXlFPuHKdCOntDfTbAA+LxwynF6v
 /KCezY0qhOnB+ZF79RfMYHrsN9tfNky6Xy6Ptt75AHs0yfhC+2Jd/fJB5zmIW9ur3LuP
 YqRuBPrw9w/yteAs7njVRhjvvtX6s12GTX3vI8UPif7m+mdyOnDyZDuUhnEYTn/Tt39F
 eo6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998044; x=1797602844;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
 b=WJmDElKjHW6MLjfKU2D8/78IP/lKwGGVTWTscsrJotK/lE+PHriDE4XaY/216W5jl3
 Ax0xLmkQ0ZsJVVSfnWssjwBzb5Wdi8GjAD0HfTIrjtU7FKzj3er2vZavBeHMXU0vUk8I
 zHh+KEieP4ZMtLt3sShOSI93W663Pt+a1o1P2a+aqwmVZUxgc4vpkWeyBIZKKn/7q08O
 YAVvnc2sVEXy+FOz0CNdfC3K9o2xHOjunu/GFMevG9hlTV2Xffmo23mEEqM/rdbxDWDK
 X4F5JR2RmKG5r5Q3ug4Bdie/CKi377TEU9JdmDlESci1nwr89WjmDZ2+hcYqMRD4l+j1
 dXrA==
X-Forwarded-Encrypted: i=1;
 AL+hErERkgERIWXoREN45Lxa1FYnAvjIecgFrVM1iM7xitdw8ASUsJfSlL77A3yHaOv/BSHwMgyn+VAvZUU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/htsXG5UFXEiCxFg3A+vUNS+1QSp8guY/SRvJAedUTPzm28Hp
 vqYml0OeoIUINWb7yKjyv2EsKUom1XTw5xp0JTYnaz+e9N5JQEM04fyYqU+Iwi/4PQbhgzxABLY
 5dmaP+DTvvJEpqgiiI7w+cxXTxl5k+KfM4SfqUtGd9A0D/2t9lCg8YGUMxLtSo566Wnz1rM0=
X-Gm-Gg: AZFdTZcVV7DdR2cPOOGOVEhDe/WIeRPH5tumMwNJz275Drh16fp30L2BIfwK0NaPNfg
 RrTz2nQn7gaeAnly39IiXH/5zmImZ0c3Ev2v20hj+dzKdUwW1v15ioRwKQL8GFaYgX5xUnMqL7k
 DPfCz8EXJbzaC/l/98H0kYyln6qr5+rFIfuUKN6Y1sZ13/Rxrf6lkeMrtFtbll9zTd9Ob7cTVi8
 us4uY21USgxZs522sc8fJLHZ8WxqwqcxsdjlBMJWoODkKafWXV3tMItwyLeYVewEXJ3/wviWmSy
 FuCwH/BrqeWvNN2gmc2rFZfscoCgElNpWGPn+cTn2a6YCcDxhARyZR6/h/1JM5zibrWpxAVwvt+
 1yHIPEPAGWEsB448PNpl2cPlna3stbSMFTZz26V3fRlcxZxhzm4Z4nPvFuYlf1kUW4OIavuU=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id
 71dfb90a1353d-5f06c0c949cmr769346e0c.5.1796998044118; 
 Fri, 11 Dec 2026 06:07:24 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id
 71dfb90a1353d-5f06c0c949cmr769244e0c.5.1796998043418; 
 Fri, 11 Dec 2026 06:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0994fd1sm82099766b.35.2026.12.11.06.07.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:07:22 -0800 (PST)
Message-ID: <e7abd6fe-ca49-41e6-9762-085ec9fb38e9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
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
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+sFiTQykM4yl
 nxJ1gcnXrAcLMzP6vAJ002SbunGykRPNMNi39AT214mF/R0b55ecL3PsywsKZjJhc5nMcggN91T
 SiH1vn1TS0DAzR18eFQAQyxAFI6BT6E=
X-Proofpoint-ORIG-GUID: 3hOj4E_rQ8EmilnI8T831gBO5xkohIsl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0turnK8mBpL0
 Gofb1AccbzuQ3stVBCVw18+qpK8cicB/e8jtV8g4Vx1Zi6WQguzzD8ct3fVDtDwew2R4/RpAqyF
 gHr+X/d7hUfLy6H8k0QOX1bY+2zPDOYhdCz/2KQ/CG0Gz7+aM8Rqizy9E/xdolceai0V2z7tObN
 DFtMtdpJ8GowAp+ad1Yx/jSRA6iuzFsgxvD2ys3boOCJTJBnpAvYcum8bCLYAWi/EANPtv/hV6p
 uQ1pLdGjy/8wysSi8IYyH1b9I8HThc/tTg5bQdnK6C+CYp/UiSTPj5knA4oP3aywoEqfVVKweiM
 p9SYSic/bUvxySqtk8hKUW5JJfm9dfudTZxV7TWQ8MaTYCLwC17WV4v7CD+AvHUishByORdiBjT
 jSLpKyTcvUW7t3babiufWTwhHLcVZGmP7qXyRbKMtXlCySRlolWoxWdkRIoxL5KK4l230qfWudJ
 nnlipejdosEQGXMiZYg==
X-Proofpoint-GUID: 3hOj4E_rQ8EmilnI8T831gBO5xkohIsl
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c039d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

> @@ -639,6 +700,14 @@ &sdhc_2 {
>  &tlmm {
>  	gpio-reserved-ranges = <40 4>, <52 4>;
>  
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop output-low from both, the PMU driver is here to take care of
the GPIO state

Konrad
