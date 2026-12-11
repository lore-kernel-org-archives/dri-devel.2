Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA87B606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZpJeHd95
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F17210E2DC;
	Fri, 11 Dec 2026 09:53:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 929FD10E2DC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:53:07 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pCoT2380312
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=; b=hmcRmlcRMukPYS8J
 m1Up2z3mYCp0i/7sSCDwUA49LXUykHdlOmO8QCbEWYqRU2XMbAsPbLN9cF71T0aP
 Bjz2cCfIw/mEWMIji6M16OJFqSDfJKbYz56slKExfttpXalv7cH8wflJH6zOKc82
 ldhtLM9XHG1U9I/XgHGBUDMw/Jj42AC6FAor3O60rBAlCY5qw/DuafDgI9nVW8OW
 rlyBBG/i3+JjFRabqaBouOF0vUbk3iDXH40Vvr30xRrvo4CjKjrFF7FewPfgFuoJ
 oMc3hRGoc/vH5HxIV7Uw0frW7qXn5LTSpjdFke+JsQf5+ApxjipMEeKexPH4jj/P
 24/F9w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9uq7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:53:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55e7c8ba388so2289951cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796982786; x=1797587586;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
 b=ZpJeHd95wbmiSryFugUYtVC0NvDdbxE/W1giEXs53fLH5gUX7wK8d7OhHocGF+OaLP
 mpXXaFgQHou6eHu2rdIBCQpj4/IzlkdgM1wM1Akq+dzoQRfaHlIOboCVbHid89Pc3c4Z
 H0wAaoZhSyVJMPasaVVQDSRskPSFRCvZFHjo/3mNPayU4l2JI1BVoVjbD2qr2YATtfo3
 yFi0+qiuTdW+8PuXJCvLfOFeXT/AxT+SZuUcRO6X0eOzcOeiUPpXRFTNnQcHrK+ReP0N
 faKqY5DDYxcDLh9OvmBMav0cY3AxlfVeJE4yxo7meZCuOK2gyTqDfQ6Jyf0e/pnZoSzu
 n4Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796982786; x=1797587586;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
 b=aROiXiGWAS0/TmYFn305NcECpI0GcEZnuFmWwGnD6tn8rVNE85wjjQKBu02wZErUyA
 4+sXQTu22m4OsZ4BhtAK0o44x1KE3WVJ7pCZSAOZsveK2zN7/l00BSk5o16mD06h1hfm
 B7DGbVV4ah1lxRfdQZTIe/NOPlPebjvmCaghnJC6VrFP/9aXaJi6EmrtoTtAkKedwnN6
 RSY5mSET4swfsxp86Ivr2Y2Vi3gnLmbqt/uv1BA3l6HaFi0ULFRxXfR7FrdSYAbyjHBh
 Rk7rPPOqMkRD3yLqLaKdFndjNddR6QEsXgeYNxRSEvZ7VA1OMT5N73hyl23nMnG33HQ8
 nRsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEDAopZgUF1YCp36xscxily8qbl0UlCVzOLyzVoxp1tyakhYNAyCoOeBzDPH8BscmJqKgK4CLPyi7I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Cl2pFJkHrJhGb22xJaAYES9+eLUIefSvOkuo0tBjaxc/TANHu
 QjX5y22jV5vDcWepRKF9ibKDAxNmwsgwwsYqTbJKtDLvfTYJT2GpF6aFhaochjNXDK3tEeZc0dm
 qxhTgxaJ8ZoPuES5R3HhMijblVNSPZjUkBKVDRx4CAKxE5TtdFgMbEO3iGV/e44LJ6mW9LBc=
X-Gm-Gg: AZFdTZeG5zXX5/FUGlhcSp8VODiFxYc/kwAZIyFlF+6CRjQaRteJPvGjL/ZdooEPUaP
 WYXNEqB4bm5U1gITXH3pB7hnsErT4XLV1pTwb5s3RhtrTGN4gNM0KQcJx91quXAhkxuI+BtNjt3
 LqxO40r0ZID0AJ+JAP+M1Int8/VPp7eToi65ODM4YN2rIXPUcjfZY2M+PtJXvU1Nkrcwml0x39o
 0DwE0n0c7sMbTQaJY5UqswfUJir8YZtqT3AsfmdNfstMaDma8wH+zy7jAHvtlMxzGUXFHlY7EZU
 ZOQRJhSZuAIEWwOFwFK4L3dzSWiAY7Pp3ffCZu5WMc2Dc7tn+X0UjfGqtpUBlea6qNMtgrEdtiz
 9BVUzXPkGtro8yvF9Xt65OKXxAtmPTKbq2NnLS4vIb8bSe0+QX99MGoT6zRa/1fQRea/FcAk=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-55e9fd250a5mr6275151cf.5.1796982785987; 
 Fri, 11 Dec 2026 01:53:05 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-55e9fd250a5mr6274981cf.5.1796982785553; 
 Fri, 11 Dec 2026 01:53:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0972fa5sm62700766b.33.2026.12.11.01.53.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 01:53:04 -0800 (PST)
Message-ID: <2b8e0d46-031e-48ef-a9d3-0be13ba0385e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:53:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sm8250-lg-timelm: enable USB
 Type-C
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
 <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX5rqlpk4x1LTb
 iWjKvS7qxeQYKB+UPdiQZ7fCNnB3epCyVU+uRtOh7SsPWF8oaaUmus6CXUEUqerwX8zuIBQDwiP
 +CSu7EZXeaRU4d0/Fah4Ar8FmOFLuPk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfXw7dsYmgIcM1R
 p1tFl476Tp7JRjKJaTmO0ukFwwy/TSWbTkR2WCYeGyYym9p9YXQhVg2vF0oiq7iYe2wyd9D5wBZ
 BXgd1L7o+2bom2Zicin1vE7lQwItsEv3KL8bcvT1uuy6mxvNNsCSeCe2OLqNWHLtXg6zlgpVmTw
 cbOFNUU/12sq6Utr63GJ5PrZO7NReZGYXvV1mAKSrrufNxDcLIoxwsnVCPsaWvpgaYK41XBOs+g
 UDPO7O45pzNf7+TKsFhgNGJVGz5pRcNvtAXixykNvB8P7vt9Iec1Ip/B28Jttdnc019uj5q7las
 HHsKzzOsJDq6Cx5jt4C31DKpIdVY/7pvRy/2OiH86HXO8qNNGTdvVVKIIMW8fxQMGXLyBDREIV2
 TJP6M4mMEotaqKY/KZjHBQUVwi6NTjSEQLRye3L55M2MZbqB2FwkM9MHGRDFxVgzEjIHoHTz0E2
 eGMrKJYrKv/8MmPFR8A==
X-Proofpoint-ORIG-GUID: l0sGq3RExgwdhDNAIHlCnlvuOk2pU5BU
X-Proofpoint-GUID: l0sGq3RExgwdhDNAIHlCnlvuOk2pU5BU
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bc802 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=q4xH9G2NSYfFoaas9PUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110039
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
> Enable the PM8150B Type-C controller in sink mode with PDO_VAR up to
> 9V/3A, and connect the OF graph endpoints for USB DWC3 and SuperSpeed
> QMP PHY orientation switching.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index be5b894b677bb..12ca5ea921fff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -10,6 +10,7 @@
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8250.dtsi"
>  #include "pm8150.dtsi"
>  #include "pm8150b.dtsi"
> @@ -556,6 +557,45 @@ volume_down_state: volume-down-state {
>  	};
>  };
>  
> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "sink";
> +		data-role = "device";

I'dve expected "dual" for both power and data roles

Konrad
