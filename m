Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0806606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I0gp4D1+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D15510F102;
	Fri, 25 Dec 2026 09:33:25 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91D4E10E231
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163510; bh=iQkuZk2uvY2FrSXrodnFc7KuF2oNYtihW+RtFYyZN0k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=I0gp4D1+NoQqFUf8xyxU4HPU+QUK6JuXQfsS63NEkFRExMDl7VItYjO6t3WXfiQ6J
 f6zF38EJR+ChWN26X8tJoNk6yfSwlSktBhAc3exMWXsDJfe1WF1xvM6k8wKU/RLl6P
 niTCSWAOzBzeoVLyq1tofEUZd9QNeRNkvGoN7IWg=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id CEEAFC35; Fri, 25 Dec 2026 09:51:46 +0800
X-QQ-mid: xmsmtpt1798163506t61udy8eg
Message-ID: <tencent_B69FEC0D0C43A77CD5F2FBD9A1DDCBC34605@qq.com>
X-QQ-XMAILINFO: OTDiW3m6JtSJbshqCQTmc5+9xENBCqyOIz4kSCn+O/EGisJ6jLlhSKgSaw5aQ4
 RYe3pmf8Zgwg1NTKUgMc+EXjeWU6DJnIcRr5lE4e3eukzkt7+/2rIy4MkjFJVRhpwiaKcJUKr5am
 CgvamckpUKbvibLYMuAbwcxsvXdnVP982q0N75S4v8plgR6iY588rcm81imAv7YMosNqGxUzco5F
 GiNiu73FDpgcqW77elRUG6aRPa0R0b7I4t5pYtnF0oFtpA7kJLB+gjPZ25VfBemWw3vH8iDZ3Ttg
 M/slW60LHYw2gr5Of7O6v7kvIoWlAZm/gz6k8An18G62uIS4Zr/JWK3UoDMjcmuJUJj5zCPENSqY
 8ScrSpp7U+JA0QVhzkacd7h9vcFt+tLuZ90+w0Uy4SYwoAQDsMkmlKHz12cAeNFhnpoDSvGAJr5N
 9O82xYj4G9LSyi85sqTkrVSm6HH5gQNy+XCH+oZ6Sj2FvtutMM32KKdJJI/vrKa8LV/S70b+pZZI
 ZFFG3YSm/2SgAh2Qsn/TF2Iwfm5WyayduEV4FWczkOzdWpogf+kThsqc4uzg+5Hk10eb9V/JS/Sw
 mSDEO05VtjcK7KVFkMavNSQeyKAofXaLGk1jNA0DF43rVptqpTbhuxTPD0FLTNXnUC6mnqwPYQBg
 mjAgqSDnfsyrJjLOjq3a1cBsNmJyN5AJko6XZlq7mvF3VQ4hKNZDk5eR/P+KyPvEUHj2XrL7osOH
 UcNd7z2CvKN33IjaPz7CLmGA4Bb3ShqzDUwUW3278qZS2euHYBq/mJ3uPZuEpwiSAQNmSPjMZ3rh
 hOtDMt2YNMaFfwATQjgylUXuOWgrsoWJ8B2P8J+UlHJDPtd0xQr/5oiDgH+xn/Z7yDwy3YM1S0uX
 UMdB3ERqSkb54C6T0ge2ftr1ma0l1dnb5cNb7YpLknyxfEKh2Ilx7q4ZfuypJgveZOOa8AWU95ep
 anwy/5VqjJsBrS/hU4WNMzS7pHQhqqytKyPgRkpVSRzayOKroFZ/iudgZ/2HJvL29oeehDeJZFW4
 5qcG8o10SG5+JWgWnVakbl00/zybXyflyw1eMQ/ZPrTCHVOxmli5Vu0j1Zjrm3ClerQJk4fb840v
 J+OwswGry+Tkto5L9siGhVvJuLEsPAm6hjsgA2whts/QqwFxwyEEKttH5yyUT8hCqWgc5m
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Zhentao Lin <173039613@qq.com>
To: krzk@kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com,
 895761900@qq.com, dave.stevenson@raspberrypi.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: Re: [PATCH 1/6] dt-bindings: Add freenove vendor prefix
Date: Fri, 25 Dec 2026 09:51:12 +0800
X-OQ-MSGID: <20261225015113.689-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261224-lush-reasonable-zebu-bf0add@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com>
 <20261224-lush-reasonable-zebu-bf0add@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:36:39AM +0100, Krzysztof Kozlowski wrote:
> Google finds Freenove, but no such product, so maybe different
> companies?

Freenove (https://www.freenove.com) is the vendor. The prefix matches
the company name and the freenove.com domain. This is our new product,
and we will list it after the PR is merged.

The commit message is expanded in v2:
https://lore.kernel.org/all/tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com/

