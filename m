Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98059606A33F
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOygjiEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyWPAzE7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6D7910F124;
	Sat, 12 Dec 2026 23:17:46 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0198A10F113
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:34 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaQNx864555
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=; b=KOygjiEekqbfpNIU
 YNhg5+hzzwtDgxGEENzhnxRVJv24HvfJ2brc1wIsUr3RimmewAWfo+yPguS99LP5
 tpFGcjuFMOZ53G0AzOJDiFYI3WiKL73xOVqzdGLqUD8uSI3uZiaoQVyp+MS37vE4
 EqGanMvWJwRe9rlU7dCx86yqoQEkLOPHawOyxHa9Kn/niU7CRPJceTLRPSO8Xrei
 qZJnI2E8y4NO+LAHJ7xB59Vq0D/+XiF4NPkO7xXmPHMf5Moez+ONf7kxT3v81dLM
 Kt/mvMM6V62sDwh+yb1F6aDgFU8RwYD5dxQ02BapXgdTyazxA8sXPLDwiKXBc+87
 Mkrg4A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9m9p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d2c49c3d9so32063491cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117453; x=1797722253;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
 b=OyWPAzE72umGkstx9qVp6wlE2PE9bJsazMEgWMq3YcF/fm9fqJ5bac48eZoHSQmI6E
 B48VCZxb/lwPe8BSFJS6PMeqqVDgGoof42DgKZ+vsH2ETVJCtPb677o8N0z/mZDkT1OR
 O+kLCDBQ+VZu7f0OTn2BPDyv8z+6+2xZzSHjwYQl2GXOkTSG7BsJ+HV61Ra3LSEmQvNE
 P0CAXQBKpo8Ns3XM9X+8C+NEYPY9XZE20jfzkXZNTETchaP+8pnXIuRhHLSKYPY0hk8y
 vVu4GDKmc/SBMSK8TP/7u7au2qfiWXWn8NJ8Yb9oK9/gOSQwnqUaXfosOqAgkMhsykv/
 RI/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117453; x=1797722253;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
 b=quJtxorzxAH26FTynzbv1lnUiuuD74Iw8BOkNC5Mm9lORvrh4NGAJYNLEmBTpUnn+P
 RuvgvGAZrR+2mQk7sCERiXjPXciZn/QOIK2cpwlcPHy/1cQJkrhkj/LqkMnom81tS89O
 eTTAOmnsESpomzOn/llcIcuRbowIYuQl3JqmB9+amaDvLvDb9j3evWfneS1tRR5tynqP
 W4bzF/FPf0jD2j5aoLt6WegRe6iYBws66p/q2IUx5SXqluW+zja2MdqP1quLKey5FIOo
 FB9pM/MKh5FFIdGzP0NQNkUhXz0+xbDWNsNbdhDbExxRpYuVWzcepv/slOKKH2bkYCSS
 V7XA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZLGn1jxNjClrscoTabMJgxQVTNP2ZZVAb3eTk7dzrpAtK4NMmCB8L7GdfUdxbhfyzcQf/3aLA1bU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8UFAzO9MjbHUiA2NWh1BIZFCMYwhsTxkZXK1f39lCje6izz04Z
 vnX75LA1EpuDTjNgSyBIA/abfCfyRk4DmnJYOeH0+jpXFpKTlCuJn6DOMtdUmmF8JaZKz8KSfXE
 YtUG966ihEeQsgvfuzkWGjCZzZnGE+qcR+PS/yxjhzfNixl8fnvsRihaTrlK1vdl5veqW7C8=
X-Gm-Gg: AZFdTZc/11YQeMLNrPRG0PeCivPNWUGFC/Hq4sZGBUJ4s15zkUEQL00zRTptolzByuN
 sGvCyFI+yJhfPitzmb1WaxQRwdL229il9JUM75tJaHTjdox/cf4vq3BrZIIu3t3Ynhj6HbuSaDb
 IBfk/7b9abROWQe8VSGm4SBc7YLEgKnRLQv7DXHtpZoAyt9wYJFEOmq8tVXo14TGQWPYPftehRR
 wvv45M3eBoyqtNYYF7nd/sSu4bK2qlkzAlD01GrrDVMn2RaRr8u2koG9rX9AeqqwQTn1e/hvclr
 cyGU+VsRc8P4r60YZ3jXwmLaRJspnWqcuB3ep3eq5AMxxsrCjO0y/dYKn4K/z9n5gq8o0s6BmZ9
 cljhn0gH0kZRjr+P4PkjL+W4HKvelSedBLvfnlJR958/sOM6Pt0s/pgWym4fyIT1rg9/1gisKiR
 BNon996zNDw3VOKbIpJdUOVFUfnNe/adfnPPFZVjVfvKAic05r7StkN9FvyhEw9A==
X-Received: by 2002:a05:622a:60f:b0:55d:84ac:5791 with SMTP id
 d75a77b69052e-55eab5db889mr36472841cf.62.1797117453443; 
 Sat, 12 Dec 2026 15:17:33 -0800 (PST)
X-Received: by 2002:a05:622a:60f:b0:55d:84ac:5791 with SMTP id
 d75a77b69052e-55eab5db889mr36472511cf.62.1797117452943; 
 Sat, 12 Dec 2026 15:17:32 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 mahadevan.p@oss.qualcomm.com, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH] drm/msm/dsi: fix AHB clock staying enabled across suspend
Date: Sun, 13 Dec 2026 01:17:24 +0200
Message-ID: <179711279339.3092400.2861362503203561022.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261006-dsi-ahb-clk-suspend-fix-v1-1-67da848e1b0a@oss.qualcomm.com>
References: <20261006-dsi-ahb-clk-suspend-fix-v1-1-67da848e1b0a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3YfSDJrS48Rp
 QetpBkQPu0MZlSVJVEv5n2SriFSn1dwlid/PF0MyA6BPlLY53+7XzC3OC6I2jb67ZTU7+SGd0ec
 CsX4U6tdfh/CLzKOBhwKpR4/42IJLKQ=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd60e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=1S5FFZvSzEafHnh2aA4A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=kacYvNCVWA4VmyqE58fU:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: 7Qbe9VI6xW4_kcD84r9_eboPyCEoMGzI
X-Proofpoint-GUID: 7Qbe9VI6xW4_kcD84r9_eboPyCEoMGzI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX12sjioygNSJP
 IMz8BXhKLhS0KoNWrilc7tJNYcICAs5ZQb2fmG97u2SUfpL/AIg3ByFGtRJQSBoa2/PA3t/dY9M
 3wwTLa6CELF7++nSOkIcikUhsBQeetZxAnw19noHhzav7ktDa5hEbZu9EloVd3LDy4UxHe72R+k
 9t5fa85HGKSN/IOGdtF6bd4vU6B8//YK/l3shB9oAFeEXICo9IC/49wYcyYtKvvb9bWgIgYXRr4
 04aMAX7QbeMd/JeKl+tCS5rpgZXysLeKF3dutbTCJ9oOYiaK/XuXzGP2c/QdWF7XxthaBFpYOFu
 FeAop5LtGbga0RSi8NO5vm6Xml66sEbJdax56JTKC9LvGyS1rhiH+VpZbzu7DKB1cIFlUDJQ8pl
 Lcl1r+g/JR63C+gUUjLH76f2egtqMWLzBYzpIY+SuOxwdD2R3tAx6YfKndKvBtXz4QlsLnCgmMy
 mT9WevJEY/6ThjFLTJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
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

On Tue, 06 Oct 2026 18:43:53 +0530, Arpit Saini wrote:
> pm_clk_suspend()/resume() only call clk_disable()/clk_enable() for the
> AHB ("iface") clock, never clk_unprepare(), so prepare_count never
> reaches 0. The clock (and its source) stays reported as enabled
> through s2idle suspend even though the display stack is fully
> suspended:
> 
>   disp_cc_mdss_ahb_clk [19200000] ->
>     disp_cc_mdss_ahb_clk_src [19200000] ->
>     bi_tcxo [19200000] -> xo-board [76800000]
>   disp_cc_mdss_ahb_clk_src [19200000] ->
>     bi_tcxo [19200000] -> xo-board [76800000]
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: fix AHB clock staying enabled across suspend
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5d803e181196

Best regards,
-- 
With best wishes
Dmitry


