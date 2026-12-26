Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72597606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGbR6D/K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=imEL2REb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1BF210E06D;
	Sat, 26 Dec 2026 14:37:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A01D10E3AF
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 14:36:43 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BQD6q1K2555397
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 14:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=SXbtqVX9pp7X2w0j4TAk0OqM
 Ts+g0/x2d3BC48Im58E=; b=NGbR6D/KsBi4pZ9buKiroGqUXz9CCTruXrum+YnB
 2oB+yqz36wUqB+OpkQTLyL55rYbyjBmWceEQuBPxDkFFDk5iHRV4GMdgXjKWsHtn
 P7IqZRVha70Yv+SlyF69sygEpR/cJ/Ot9tL6Ez+Xy6PzOUbCmTtIcN0Ayu21VN7l
 VsCMzQHfFYTQHGGDNbFo3Jag6mvWRlxlai8cKFCc+MhFA1UuZcOl2XLvZjWjxNhv
 XyNPqU7f+Q/mZin7up2a46ikjiET+GojKafMkA0cePfzlxcz+oyF2ewX7Yg5OUsJ
 54Ad1wD3Rqcuj5mj4ncIvyv/FWyiH5ZqJ4USk7e2avgosg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh0w7k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 14:36:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-953fd87160fso736987485a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 06:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798295802; x=1798900602;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SXbtqVX9pp7X2w0j4TAk0OqMTs+g0/x2d3BC48Im58E=;
 b=imEL2REbMZx3wrau5E1a1B1zNPA0XsBwnrhVzt8I7TykJbMzEPatWoKCdRsFnmGnts
 uEXQ/gO5ymAMNuoL1i8aDIOPbGr9HvMvGQkxQA6sYB+AUO+Svqv63LS7hOXQmv1IvWda
 7joTsxSMBdToQGTfyU5GRS+Q8LLutvHGCyZauUn3HLwGnizTq+bl5Z6cex9YWitjNPgM
 htR8uVHxHSiuBbGS5rS5UEroDtHel/qWU4i1YdNr+NX1LtvkU2r1DjwCnSdff4jSqxEq
 ywsuXB46ZrNxHfVT1pCGantJhQ/jQA9X1ltaq1e/gm2wPEeDi0xqLi68LxTSSonQF3Ln
 daTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798295802; x=1798900602;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SXbtqVX9pp7X2w0j4TAk0OqMTs+g0/x2d3BC48Im58E=;
 b=HYR0kpBFzU0WvDSMbRIssiPi/SmbKbFpqnNqU9rPM1xsXhpQSrFb2YEArtQe30+JJQ
 CHSK5kX9z0Pm+xlfBvnzW5x/gvRRP6Wy8kIeOln+IxmsuFE2zW+ci88R6eWerzP/1DVJ
 Lw/+d+CqD8Qev0nU42FqCTZXbK2i4sGhCKAHlss5p+cmONig7V6wWPyffEcbW7O7gSeK
 tG0fej6Dbry2HjQ7nabd3iixk5XD7J1hKrD2mm2hFtFgKIdOrXxHCgoHJR5RO9FC7xWG
 V48qRnWhhGsWUWmgTcuJZ7znc0by7fMTDtfH6klrwSTNT/0/+BQ6AQr/1yOojOFHygNI
 bYhA==
X-Forwarded-Encrypted: i=1;
 AL+hErFw4mzRGuhPU7T/vBLSJQLwTvGb/2pyYKaPzFi783+O6EHsY3juqcyEkebX0rKFP4MFCLDcgcnXnWQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uENWHKJYxXly5geHaptsSjZQ7kn7oTsznhZqvlQLGf6b7VRqAsX
 Kz1oUJ46R1kBI9OrPrR9dZ/CGz0GWho9ZpMqabXstkv1U2twhCrx1nQYqScwLMHQGwBdlee2tAr
 hpcUzIP5MPBs/B1DKBa3144PQegABx1nCoge7YcncdmUm+Cn2ZzEj+YPVK1HaCjq9LC/ORjA=
X-Gm-Gg: AZFdTZcK9YxRWbfAfZNPUVT0+MC004f7tFnAAmmP3BHcbkajUkA7YdfZJq4XE+KncGQ
 rcBO799zaEz07IIr14EOMShGxEt9dH6O1fRyY8GNUbZU0RnsUk7A1xQbs/My4UV6f+b1xvgnkKu
 Fm24YBGtsc89MhRZjPgaSZinMWEx6GvJVQ5fkmj44DXZjmLNUjXG92dbny94c/SxHf14B9IUp30
 EkIAnFkmtXy8VpsyjFQtGyg/+2zZwywAd+IvwYDyL2sun/RAeUG/xjcBpkQVI2fI2lDAEPcTNVb
 gUUBrdIa10nQMh2+6S2is3MGdtHIy3WZWZFy2ew6VO+3CIWAC03gcy37S7ZNzikqI22D8xWEvwV
 HIl8CWp/d1V6iD0a93EEcz0rWEdH/N2Nzu2F3WOF3Wx8B+J8GlGNjk5XD+Q5k1r83VieHKjpjpS
 DCNPJYRJmgs2xl4vVqPA35GEG7JZu95ittNntLNmIQSUSQgosqB+0CnBttm97yN0zrwreBMpq4
X-Received: by 2002:a05:620a:4d82:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-9562c1f055amr1845619985a.51.1798295801502; 
 Sat, 26 Dec 2026 06:36:41 -0800 (PST)
X-Received: by 2002:a05:620a:4d82:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-9562c1f055amr1845615485a.51.1798295800833; 
 Sat, 26 Dec 2026 06:36:40 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c772acea14sm7240061fa.17.2026.12.26.06.36.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:36:38 -0800 (PST)
Date: Sat, 26 Dec 2026 16:36:36 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/msm/dp: support eDP panels and bridges without
 aux-bus
Message-ID: <yghepb7qnxun2aczhyxzovzdneacmbkwynugr5tkzdkt4awo3b@dg7exhmtrmeo>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
 <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1OCBTYWx0ZWRfXz8JLuoTI1nC6
 dce8tvx1XLBD9OHAahClQo90/SY237slS39N28Et/G58o51XuzCrTwR2hbOSws+g/swgMCBi8of
 uBxK1Lo//g72gDkNuMT8FuDUdlhzmg4hlyFxRcLNG2ir0t53oxCjbYpSNnZsNrGFeQrCmyWxEU2
 xyqazKPRPT+D+WiXv9XgzYyvwubcvB8CkUcG1h5RS8rW7YHPmA/ogq7eSkABSgDpWpEXPuG/H0I
 cB4S9p/hyj42Km+LpuZMb35r8OV4x7pOIWxAOa0trmF1e+hChunOhrRNuqpoR5Ye3IMQO6/95Vj
 KiKO8ZnWJjDOWkG5zMOZ+XfeApDgPbM8HY0qpMJ6ehpK/GjibI7s/2RaTB26LjrXyYiTmK4Te6X
 30F9JOlRIZTcNgHbGE3WjQV5/tRxYgGIJU0oeQpc5iUvdmDg3bUhcS/ghJQapLEkAb/HA5upMGm
 c1W0Q9N8mUhUOnOiy+Q==
X-Proofpoint-ORIG-GUID: a9sYraDQghaH4Pm2oYlxcxjYj69K4dXu
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b2fd0fa cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=G1alKJOWjTlATDDixKoA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1OCBTYWx0ZWRfX3YmzcIX+JtOB
 4X3eelDj2ghxOS4SPS0mqHFNLAXfAh+U1xfNUtcar9W9FZOZdiN1rw9VU/u1WdEokhzdfz1AuNi
 ejaMOkv3jyv9aU+PZn2E0RuaYnOsR1U=
X-Proofpoint-GUID: a9sYraDQghaH4Pm2oYlxcxjYj69K4dXu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260058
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 12:31:27AM +0100, Gianfranco Mariotti wrote:
> msm_dp_display_get_connector_type() currently treats a controller as eDP
> only when an aux-bus/panel child node is present in DT. Boards that wire
> a non-aux-bus eDP panel or an eDP-to-LVDS bridge (such as nxp-ptn3460)

AUX bus is crucial for eDP functionality. Even PTN3460 has AUX bus
connection (which we don't model in the DT, but see below).

> to port@1 are therefore configured as external DisplayPort: the PHY is
> put in PHY_SUBMODE_DP instead of PHY_SUBMODE_EDP, eDP mode bring-up is
> skipped, and external DP bridge ops are registered instead of
> msm_edp_bridge_ops.
> 
> Check the downstream DT graph from port@1 during probe using
> of_drm_find_panel() and of_drm_find_and_get_bridge(), walking past
> transparent DRM_MODE_CONNECTOR_Unknown bridges (such as the QMP combo
> PHY drm_aux_bridge or redrivers) to find the endpoint connector type
> without allocating a panel_bridge early. Treat DRM_MODE_CONNECTOR_eDP
> and DRM_MODE_CONNECTOR_LVDS endpoints as eDP, and only populate the DP
> AUX bus when an available aux-bus/panel child exists.

From what I can see, the PTN3460 still has an AUX bus connection, but so
do normal DP-via-USB-C connectors. I think instead we need to extend the
bindings to route the AUX bus explicitly in all the cases. It's more
complicated in case of the USB-C connectors since DP AUX bus is no
longer a simple wire-to-wire connection. I will try to give it a
thought.

> 
> Fixes: d8f177ba1b98 ("drm/msm/dp: Add support for determining the eDP/DP mode from DT")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 140 ++++++++++++++++++++++++----
>  1 file changed, 124 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index 0fa1bdfc6c59..ada0bbd8b347 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -8,6 +8,7 @@
>  #include <linux/uaccess.h>
>  #include <linux/debugfs.h>
>  #include <linux/component.h>
> +#include <linux/of_graph.h>
>  #include <linux/of_irq.h>
>  #include <linux/phy/phy.h>
>  #include <linux/delay.h>
> @@ -15,6 +16,7 @@
>  #include <drm/display/drm_dp_aux_bus.h>
>  #include <drm/display/drm_hdmi_audio_helper.h>
>  #include <drm/drm_edid.h>
> +#include <drm/drm_panel.h>
>  
>  #include "msm_drv.h"
>  #include "msm_kms.h"
> @@ -1177,23 +1179,127 @@ static int msm_dp_auxbus_done_probe(struct drm_dp_aux *aux)
>  	return msm_dp_display_probe_tail(aux->dev);
>  }
>  
> -static int msm_dp_display_get_connector_type(struct platform_device *pdev,
> -					 const struct msm_dp_desc *desc)
> +static bool msm_dp_display_has_aux_bus_panel(struct device_node *node)
>  {
> -	struct device_node *node = pdev->dev.of_node;
> -	struct device_node *aux_bus = of_get_child_by_name(node, "aux-bus");
> -	struct device_node *panel = of_get_child_by_name(aux_bus, "panel");
> -	int connector_type;
> -
> -	if (panel)
> -		connector_type = DRM_MODE_CONNECTOR_eDP;
> -	else
> -		connector_type = DRM_MODE_SUBCONNECTOR_DisplayPort;
> +	struct device_node *aux_bus;
> +	struct device_node *panel;
>  
> +	/* Match of_dp_aux_populate_bus() availability lookup semantics. */
> +	aux_bus = of_get_child_by_name(node, "aux-bus");
> +	panel = of_get_available_child_by_name(aux_bus, "panel");
>  	of_node_put(panel);
>  	of_node_put(aux_bus);
>  
> -	return connector_type;
> +	return panel;
> +}
> +
> +static int msm_dp_display_get_downstream_type(struct device_node *node)
> +{
> +	struct device_node *prev_node;
> +	struct device_node *remote;
> +	int type = DRM_MODE_CONNECTOR_Unknown;
> +	int hops = 0;
> +
> +	if (!of_graph_is_present(node))
> +		return DRM_MODE_CONNECTOR_Unknown;
> +
> +	remote = of_graph_get_remote_node(node, 1, 0);
> +	if (!remote)
> +		return DRM_MODE_CONNECTOR_Unknown;
> +
> +	prev_node = of_node_get(node);
> +
> +	while (remote) {
> +		struct drm_panel *panel;
> +		struct drm_bridge *bridge;
> +		struct device_node *next_remote;
> +
> +		panel = of_drm_find_panel(remote);
> +		if (!IS_ERR(panel)) {
> +			type = panel->connector_type;
> +			drm_panel_put(panel);
> +			break;
> +		}
> +
> +		bridge = of_drm_find_and_get_bridge(remote);
> +		if (!bridge) {
> +			/*
> +			 * Hop 0 is the controller's direct port@1 target, which
> +			 * devm_drm_of_get_bridge() requires to probe. Beyond
> +			 * hop 0, the preceding bridge is already registered, so
> +			 * an unregistered remote is a passive/non-bridge node.
> +			 */
> +			if (hops == 0)
> +				type = -EPROBE_DEFER;
> +			break;
> +		}
> +
> +		type = bridge->type;
> +		drm_bridge_put(bridge);
> +		if (type != DRM_MODE_CONNECTOR_Unknown)
> +			break;
> +
> +		if (++hops >= 8) {
> +			type = -EINVAL;
> +			break;
> +		}
> +
> +		next_remote = of_graph_get_remote_node(remote, 0, 0);

This might work for some bridges, but not for the other bridges. We
don't have any DT binding requirements common for all bridges.

Moreover, this should be largely unnecessary as the DRM core would
determine the connector's type on its own by looking at the end of the
chain.

For your quest of determining whether to put the DP controller into the
DP or eDP mode, maybe we should stop putting the head in the sand,
define corresponding bus types and use the bus-type property to specify
eDP busses.

> +		if (!next_remote || next_remote == prev_node) {
> +			of_node_put(next_remote);
> +			next_remote = of_graph_get_remote_node(remote, 1, 0);
> +			if (!next_remote || next_remote == prev_node) {
> +				of_node_put(next_remote);
> +				next_remote = of_graph_get_remote_node(remote, 1, -1);
> +			}
> +		}
> +		if (next_remote == prev_node) {
> +			of_node_put(next_remote);
> +			next_remote = NULL;
> +		}
> +
> +		of_node_put(prev_node);
> +		prev_node = remote;
> +		remote = next_remote;
> +	}
> +
> +	of_node_put(remote);
> +	of_node_put(prev_node);
> +
> +	return type;
> +}
> +
> +static int msm_dp_display_setup_connector_type(struct msm_dp_display_private *dp)
> +{
> +	struct platform_device *pdev = dp->msm_dp_display.pdev;
> +	struct device_node *node = pdev->dev.of_node;
> +	int bridge_type;
> +
> +	if (msm_dp_display_has_aux_bus_panel(node)) {
> +		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
> +		dp->msm_dp_display.is_edp = true;
> +		return 0;
> +	}
> +
> +	bridge_type = msm_dp_display_get_downstream_type(node);
> +	if (bridge_type < 0)
> +		return dev_err_probe(&pdev->dev, bridge_type,
> +				     "failed to resolve downstream bridge\n");
> +
> +	/*
> +	 * Treat eDP panels and eDP-to-LVDS bridges (e.g. nxp-ptn3460,
> +	 * parade-ps8622) as eDP on the controller side.
> +	 */
> +	if (bridge_type == DRM_MODE_CONNECTOR_eDP ||
> +	    bridge_type == DRM_MODE_CONNECTOR_LVDS) {

Or it can be eDP-to-DSI bridge. Or eDP-to-DSI + DSI-to-HDMI. We should
not be looking at the end of the chain to determine the beginning of the
chain.

> +		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
> +		dp->msm_dp_display.is_edp = true;
> +	} else {
> +		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_DisplayPort;
> +		dp->msm_dp_display.is_edp = false;
> +	}
> +
> +	return 0;
>  }
>  
>  static void __iomem *msm_dp_ioremap(struct platform_device *pdev, int idx, size_t *len)
> @@ -1328,12 +1434,13 @@ static int msm_dp_display_probe(struct platform_device *pdev)
>  
>  	dp->msm_dp_display.pdev = pdev;
>  	dp->id = desc->id;
> -	dp->msm_dp_display.connector_type = msm_dp_display_get_connector_type(pdev, desc);
>  	dp->wide_bus_supported = desc->wide_bus_supported;
> -	dp->msm_dp_display.is_edp =
> -		(dp->msm_dp_display.connector_type == DRM_MODE_CONNECTOR_eDP);
>  	dp->hpd_isr_status = 0;
>  
> +	rc = msm_dp_display_setup_connector_type(dp);
> +	if (rc)
> +		return rc;
> +
>  	mutex_init(&dp->plugged_lock);
>  
>  	rc = msm_dp_display_get_io(dp);
> @@ -1361,7 +1468,8 @@ static int msm_dp_display_probe(struct platform_device *pdev)
>  	if (rc)
>  		goto err;
>  
> -	if (dp->msm_dp_display.is_edp) {
> +	if (dp->msm_dp_display.is_edp &&
> +	    msm_dp_display_has_aux_bus_panel(pdev->dev.of_node)) {
>  		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
>  		if (rc) {
>  			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
> -- 
> 2.50.1
> 

-- 
With best wishes
Dmitry
